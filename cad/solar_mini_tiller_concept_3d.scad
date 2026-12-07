// Solar Mini Tiller - preliminary parametric 3D concept
// Units: millimetres. Open in OpenSCAD and press F5/F6 to preview/render.
// IMPORTANT: Concept visualization only; not a fabrication-ready design.
// Dimensions and component placement must be verified before manufacturing.

$fn = 48;

// Main proposed envelope
frame_L = 800;
frame_W = 500;
frame_H = 60;
wheel_d = 300;
wheel_w = 45;
wheel_r = wheel_d/2;
axle_z = wheel_r;
frame_z = axle_z + 85;

// Frame rails and cross-members
module frame() {
    color("dimgray") {
        translate([0, -frame_W/2, frame_z]) cube([frame_L, 35, frame_H]);
        translate([0, frame_W/2-35, frame_z]) cube([frame_L, 35, frame_H]);
        for (x=[150, 400, 650])
            translate([x, -frame_W/2, frame_z]) cube([30, frame_W, frame_H]);
    }
}

// Wheels are schematic solid tyres with simple hubs
module wheel(xpos, ypos) {
    color("black")
    translate([xpos, ypos, axle_z])
        rotate([90,0,0]) cylinder(h=wheel_w, r=wheel_r, center=true);
    color("silver")
    translate([xpos, ypos, axle_z])
        rotate([90,0,0]) cylinder(h=wheel_w+2, r=42, center=true);
}

// Motor placeholder (24V, 500W; actual dimensions TBD)
module motor() {
    color("steelblue")
    translate([270, 0, frame_z+frame_H+55])
        rotate([0,90,0]) cylinder(h=190, r=58, center=true);
    color("silver")
    translate([270, 0, frame_z+frame_H+55])
        rotate([0,90,0]) cylinder(h=196, r=18, center=true);
}

// Battery enclosure placeholder
module battery_box() {
    color("darkgreen")
    translate([520, 0, frame_z+frame_H+45])
        cube([220, 260, 90], center=true);
}

// Solar panel schematic on raised rear support
module solar_panel() {
    color("royalblue")
    translate([590, 0, frame_z+frame_H+210])
        cube([330, 360, 18], center=true);
    color("silver")
    for (x=[430,750])
        translate([x,0,frame_z+frame_H+125])
            cube([18,300,170], center=true);
}

// Rotary tiller housing and vertical-axis blade/tine placeholders.
// Actual blade geometry, shaft sizing and guards require engineering design.
module tiller_assembly() {
    color("orange")
    translate([90,0,frame_z-80])
        cube([170, 400, 65], center=true);

    // Two vertical-axis rotor shafts with simple radial tine bars
    for (x=[45,135]) {
        color("silver")
        translate([x,0,frame_z-130])
            cylinder(h=115, r=12, center=true);
        for (a=[0:90:270]) {
            color("orange")
            rotate([0,0,a])
                translate([x,55,frame_z-175])
                    cube([12,110,16], center=true);
        }
    }
}

// Handle bars
module handle() {
    color("dimgray") {
        hull() {
            translate([760,-110,frame_z+frame_H+30]) sphere(r=12);
            translate([1030,-170,frame_z+frame_H+330]) sphere(r=12);
        }
        hull() {
            translate([760,110,frame_z+frame_H+30]) sphere(r=12);
            translate([1030,170,frame_z+frame_H+330]) sphere(r=12);
        }
        translate([1030,0,frame_z+frame_H+330])
            rotate([90,0,0]) cylinder(h=360,r=13,center=true);
    }
}

module machine() {
    frame();
    wheel(170, -frame_W/2-wheel_w/2);
    wheel(650, -frame_W/2-wheel_w/2);
    wheel(170, frame_W/2+wheel_w/2);
    wheel(650, frame_W/2+wheel_w/2);
    motor();
    battery_box();
    solar_panel();
    tiller_assembly();
    handle();
}

machine();
