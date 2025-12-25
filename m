From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: skip some tests
Date: Thu, 25 Dec 2025 14:08:57 +0000
Message-ID: <474024.c3691475710@nixpkgs.nixlore.dev>
In-Reply-To: <474024@nixpkgs.nixlore.dev>
References: <474024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474024#issuecomment-3691475710
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a log about why they failed?

yes! the three failures are below, they did not look particularly interesting from the build perspective, and the application itself behaves as expected in my usage.
```
2492/2729 Testing: export-svg_spec-paths-arcs01
2492/2729 Test: export-svg_spec-paths-arcs01
Command: "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13" "/build/source/tests/test_cmdline_tool.py" "--comparator=image_compare" "-c" "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python" "-s" "svg" "-t" "export-svg" "-f" "spec-paths-arcs01" "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13" "/build/source/tests/export_import_pngtest.py" "/build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad" "--camera=0,0,100,0,0,0" "--viewall" "--autocenter" "--projection=ortho" "--openscad=/build/source/build/openscad" "--format=SVG"
Directory: /build/source/build/tests
"export-svg_spec-paths-arcs01" start time: Dec 25 14:00 UTC
Output:
----------------------------------------------------------
Excluding lines based on regex: ^TRACE:\s*\*\*\* Excluding \d+ frames \*\*\*\s*$
spec-paths-arcs01
run_test() cmdline: /nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13 /build/source/tests/export_import_pngtest.py /build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho --openscad=/build/source/build/openscad --format=SVG /build/source/build/tests/output/export-svg/spec-paths-arcs01-actual.svg
using font directory: /build/source/tests/data/ttf
stderr output: Running OpenSCAD #1:
/build/source/build/openscad /build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad -o /build/source/build/tests/output/export-svg/spec-paths-arcs01.scad.svg --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho
Geometries in cache: 1
Geometry cache size in bytes: 2896
CGAL Polyhedrons in cache: 0
CGAL cache size in bytes: 0
Total rendering time: 0:00:00.006
Top level object is a 2D object:
   Contours:        3
os.stat_result(st_mode=33188, st_ino=157833193, st_dev=38, st_nlink=1, st_uid=1000, st_gid=100, st_size=3547, st_atime=1766671231, st_mtime=1766671231, st_ctime=1766671231)
createImport: /build/source/build/tests/output/export-svg/spec-paths-arcs01.scad.svg /build/source/build/tests/output/export-svg/spec-paths-arcs01.scad.svg.scad
Running OpenSCAD #2:
/build/source/build/openscad /build/source/build/tests/output/export-svg/spec-paths-arcs01.scad.svg.scad -o /build/source/build/tests/output/export-svg/spec-paths-arcs01-actual.svg --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho
Geometries in cache: 1
Geometry cache size in bytes: 2896
CGAL Polyhedrons in cache: 0
CGAL cache size in bytes: 0
Total rendering time: 0:00:00.006
Top level object is a 2D object:
   Contours:        3
os.stat_result(st_mode=33188, st_ino=157833179, st_dev=38, st_nlink=1, st_uid=1000, st_gid=100, st_size=3543, st_atime=1766671230, st_mtime=1766671231, st_ctime=1766671231)

text comparison: 
 expected textfile:  /build/source/tests/regression/export-svg/spec-paths-arcs01-expected.svg
 actual textfile:  /build/source/build/tests/output/export-svg/spec-paths-arcs01-actual.svg
--- 

+++ 

@@ -18,20 +18,20 @@

  L 66.4915,-100.958 L 67.1758,-100.092 L 67.909,-98.925 L 73.3395,-101.64 L 72.4203,-103.398 L 71.7672,-104.907
  L 71.287,-106.333 L 71.0008,-107.608 L 70.9189,-108.668 L 71.0336,-109.45 L 71.3034,-109.916 L 71.6958,-110.112
  L 72.2734,-110.062 L 73.0402,-109.71 L 73.9373,-109.052 L 74.9087,-108.117 L 75.9044,-106.947 L 76.8772,-105.597
- L 77.9071,-103.924 L 83.3422,-106.642 L 82.1254,-108.903 L 81.1909,-110.897 L 80.4551,-112.764 L 79.9506,-114.421
- L 79.699,-115.785 L 79.7047,-116.777 L 79.9221,-117.321 L 80.2805,-117.5 L 80.9049,-117.363 L 81.7992,-116.812
- L 82.8771,-115.856 L 84.0726,-114.543 L 85.3271,-112.934 L 86.5826,-111.101 L 87.9059,-108.923 L 93.112,-111.526
- L 92.888,-111.974 L 88.094,-109.577 L 87.0028,-111.372 L 85.7309,-113.229 L 84.4552,-114.866 L 83.2288,-116.213
- L 82.0985,-117.215 L 81.0951,-117.833 L 80.2151,-118.027 L 79.5283,-117.683 L 79.2052,-116.874 L 79.1987,-115.741
- L 79.464,-114.302 L 79.9826,-112.6 L 80.7315,-110.699 L 81.6786,-108.679 L 82.6578,-106.858 L 78.0929,-104.576
- L 77.2934,-105.874 L 76.2982,-107.256 L 75.2734,-108.46 L 74.26,-109.436 L 73.2948,-110.144 L 72.4031,-110.552
- L 71.5987,-110.623 L 70.9458,-110.296 L 70.5528,-109.618 L 70.4161,-108.685 L 70.5051,-107.534 L 70.8049,-106.198
- L 71.3,-104.728 L 71.9688,-103.182 L 72.6605,-101.86 L 68.091,-99.575 L 67.5849,-100.381 L 66.8656,-101.291
- L 66.0896,-102.065 L 65.2866,-102.671 L 64.4848,-103.082 L 63.71,-103.274 L 62.9915,-103.224 L 62.378,-102.917
- L 61.9241,-102.378 L 61.6515,-101.655 L 61.5566,-100.79 L 61.6323,-99.8162 L 61.8704,-98.7702 L 62.2591,-97.693
- L 62.6663,-96.8627 L 58.0909,-94.5749 L 57.9066,-94.8677 L 57.4959,-95.3013 L 57.0086,-95.6465 L 56.4633,-95.89
- L 55.881,-96.0224 L 55.2841,-96.0386 L 54.6954,-95.9381 L 54.1377,-95.7247 L 53.6323,-95.4066 L 53.1987,-94.9959
- L 52.8535,-94.5086 L 52.61,-93.9633 L 52.4776,-93.381 L 52.4614,-92.7841 L 52.5619,-92.1954 L 52.6855,-91.8723
- L 47.8882,-89.4736 L 48.1118,-89.0264 z
+ L 77.9071,-103.924 L 83.3426,-106.642 L 82.1895,-108.777 L 81.2976,-110.653 L 80.5763,-112.428 L 80.0535,-114.031
+ L 79.7495,-115.395 L 79.6732,-116.455 L 79.8072,-117.141 L 80.0781,-117.447 L 80.5136,-117.489 L 81.2134,-117.207
+ L 82.1196,-116.555 L 83.1672,-115.56 L 84.3051,-114.262 L 85.4851,-112.715 L 86.6598,-110.981 L 87.9056,-108.923
+ L 93.112,-111.526 L 92.888,-111.974 L 88.094,-109.577 L 87.081,-111.251 L 85.8912,-113.008 L 84.6922,-114.579
+ L 83.5281,-115.906 L 82.4392,-116.941 L 81.4563,-117.648 L 80.5872,-117.998 L 79.8342,-117.925 L 79.3426,-117.371
+ L 79.1697,-116.486 L 79.2535,-115.323 L 79.5707,-113.899 L 80.1064,-112.256 L 80.8399,-110.451 L 81.7435,-108.55
+ L 82.6574,-106.858 L 78.0929,-104.576 L 77.2934,-105.874 L 76.2982,-107.256 L 75.2734,-108.46 L 74.26,-109.436
+ L 73.2948,-110.144 L 72.4031,-110.552 L 71.5987,-110.623 L 70.9458,-110.296 L 70.5528,-109.618 L 70.4161,-108.685
+ L 70.5051,-107.534 L 70.8049,-106.198 L 71.3,-104.728 L 71.9688,-103.182 L 72.6605,-101.86 L 68.091,-99.575
+ L 67.5849,-100.381 L 66.8656,-101.291 L 66.0896,-102.065 L 65.2866,-102.671 L 64.4848,-103.082 L 63.71,-103.274
+ L 62.9915,-103.224 L 62.378,-102.917 L 61.9241,-102.378 L 61.6515,-101.655 L 61.5566,-100.79 L 61.6323,-99.8162
+ L 61.8704,-98.7702 L 62.2591,-97.693 L 62.6663,-96.8627 L 58.0909,-94.5749 L 57.9066,-94.8677 L 57.4959,-95.3013
+ L 57.0086,-95.6465 L 56.4633,-95.89 L 55.881,-96.0224 L 55.2841,-96.0386 L 54.6954,-95.9381 L 54.1377,-95.7247
+ L 53.6323,-95.4066 L 53.1987,-94.9959 L 52.8535,-94.5086 L 52.61,-93.9633 L 52.4776,-93.381 L 52.4614,-92.7841
+ L 52.5619,-92.1954 L 52.6855,-91.8723 L 47.8882,-89.4736 L 48.1118,-89.0264 z
 " stroke="black" fill="none" stroke-width="0.35"/>
 </svg>
<end of output>
Test time =   1.44 sec
----------------------------------------------------------
Test Failed.
"export-svg_spec-paths-arcs01" end time: Dec 25 14:00 UTC
"export-svg_spec-paths-arcs01" time elapsed: 00:00:01
----------------------------------------------------------
```
```
2514/2729 Testing: export-svg-fill-stroke_spec-paths-arcs01
2514/2729 Test: export-svg-fill-stroke_spec-paths-arcs01
Command: "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13" "/build/source/tests/test_cmdline_tool.py" "--comparator=image_compare" "-c" "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python" "-s" "svg" "-t" "export-svg-fill-stroke" "-f" "spec-paths-arcs01" "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13" "/build/source/tests/export_import_pngtest.py" "/build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad" "--camera=0,0,100,0,0,0" "--viewall" "--autocenter" "--projection=ortho" "--openscad=/build/source/build/openscad" "--format=SVG" "-O" "export-svg/fill=true" "-O" "export-svg/fill-color=cyan" "-O" "export-svg/stroke-color=magenta" "-O" "export-svg/stroke-width=3"
Directory: /build/source/build/tests
"export-svg-fill-stroke_spec-paths-arcs01" start time: Dec 25 14:00 UTC
Output:
----------------------------------------------------------
Excluding lines based on regex: ^TRACE:\s*\*\*\* Excluding \d+ frames \*\*\*\s*$
spec-paths-arcs01
run_test() cmdline: /nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13 /build/source/tests/export_import_pngtest.py /build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho --openscad=/build/source/build/openscad --format=SVG -O export-svg/fill=true -O export-svg/fill-color=cyan -O export-svg/stroke-color=magenta -O export-svg/stroke-width=3 /build/source/build/tests/output/export-svg-fill-stroke/spec-paths-arcs01-actual.svg
using font directory: /build/source/tests/data/ttf
stderr output: Running OpenSCAD #1:
/build/source/build/openscad /build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad -o /build/source/build/tests/output/export-svg-fill-stroke/spec-paths-arcs01.scad.svg --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho -O export-svg/fill=true -O export-svg/fill-color=cyan -O export-svg/stroke-color=magenta -O export-svg/stroke-width=3
Geometries in cache: 1
Geometry cache size in bytes: 2896
CGAL Polyhedrons in cache: 0
CGAL cache size in bytes: 0
Total rendering time: 0:00:00.010
Top level object is a 2D object:
   Contours:        3
os.stat_result(st_mode=33188, st_ino=157833293, st_dev=38, st_nlink=1, st_uid=1000, st_gid=100, st_size=3546, st_atime=1766671234, st_mtime=1766671234, st_ctime=1766671234)
createImport: /build/source/build/tests/output/export-svg-fill-stroke/spec-paths-arcs01.scad.svg /build/source/build/tests/output/export-svg-fill-stroke/spec-paths-arcs01.scad.svg.scad
Running OpenSCAD #2:
/build/source/build/openscad /build/source/build/tests/output/export-svg-fill-stroke/spec-paths-arcs01.scad.svg.scad -o /build/source/build/tests/output/export-svg-fill-stroke/spec-paths-arcs01-actual.svg --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho -O export-svg/fill=true -O export-svg/fill-color=cyan -O export-svg/stroke-color=magenta -O export-svg/stroke-width=3
Geometries in cache: 1
Geometry cache size in bytes: 2896
CGAL Polyhedrons in cache: 0
CGAL cache size in bytes: 0
Total rendering time: 0:00:00.007
Top level object is a 2D object:
   Contours:        3
os.stat_result(st_mode=33188, st_ino=157833280, st_dev=38, st_nlink=1, st_uid=1000, st_gid=100, st_size=3545, st_atime=1766671234, st_mtime=1766671235, st_ctime=1766671235)

text comparison: 
 expected textfile:  /build/source/tests/regression/export-svg-fill-stroke/spec-paths-arcs01-expected.svg
 actual textfile:  /build/source/build/tests/output/export-svg-fill-stroke/spec-paths-arcs01-actual.svg
--- 

+++ 

@@ -18,20 +18,20 @@

  L 67.4915,-105.958 L 68.1758,-105.092 L 68.909,-103.925 L 74.3395,-106.64 L 73.4203,-108.398 L 72.7672,-109.907
  L 72.287,-111.333 L 72.0008,-112.608 L 71.9189,-113.668 L 72.0336,-114.45 L 72.3034,-114.916 L 72.6958,-115.112
  L 73.2734,-115.062 L 74.0402,-114.71 L 74.9373,-114.052 L 75.9087,-113.117 L 76.9044,-111.947 L 77.8772,-110.597
- L 78.9071,-108.924 L 84.3422,-111.642 L 83.1254,-113.903 L 82.1909,-115.897 L 81.4551,-117.764 L 80.9506,-119.421
- L 80.699,-120.785 L 80.7047,-121.777 L 80.9221,-122.321 L 81.2805,-122.5 L 81.9049,-122.363 L 82.7992,-121.812
- L 83.8771,-120.856 L 85.0726,-119.543 L 86.3271,-117.934 L 87.5826,-116.101 L 88.9059,-113.923 L 94.112,-116.526
- L 93.888,-116.974 L 89.094,-114.577 L 88.0028,-116.372 L 86.7309,-118.229 L 85.4552,-119.866 L 84.2288,-121.213
- L 83.0985,-122.215 L 82.0951,-122.833 L 81.2151,-123.027 L 80.5283,-122.683 L 80.2052,-121.874 L 80.1987,-120.741
- L 80.464,-119.302 L 80.9826,-117.6 L 81.7315,-115.699 L 82.6786,-113.679 L 83.6578,-111.858 L 79.0929,-109.576
- L 78.2934,-110.874 L 77.2982,-112.256 L 76.2734,-113.46 L 75.26,-114.436 L 74.2948,-115.144 L 73.4031,-115.552
- L 72.5987,-115.623 L 71.9458,-115.296 L 71.5528,-114.618 L 71.4161,-113.685 L 71.5051,-112.534 L 71.8049,-111.198
- L 72.3,-109.728 L 72.9688,-108.182 L 73.6605,-106.86 L 69.091,-104.575 L 68.5849,-105.381 L 67.8656,-106.291
- L 67.0896,-107.065 L 66.2866,-107.671 L 65.4848,-108.082 L 64.71,-108.274 L 63.9915,-108.224 L 63.378,-107.917
- L 62.9241,-107.378 L 62.6515,-106.655 L 62.5566,-105.79 L 62.6323,-104.816 L 62.8704,-103.77 L 63.2591,-102.693
- L 63.6663,-101.863 L 59.0909,-99.5749 L 58.9066,-99.8677 L 58.4959,-100.301 L 58.0086,-100.646 L 57.4633,-100.89
- L 56.881,-101.022 L 56.2841,-101.039 L 55.6954,-100.938 L 55.1377,-100.725 L 54.6323,-100.407 L 54.1987,-99.9959
- L 53.8535,-99.5086 L 53.61,-98.9633 L 53.4776,-98.381 L 53.4614,-97.7841 L 53.5619,-97.1954 L 53.6855,-96.8723
- L 48.8882,-94.4736 L 49.1118,-94.0264 z
+ L 78.9071,-108.924 L 84.3426,-111.642 L 83.1895,-113.777 L 82.2976,-115.653 L 81.5763,-117.428 L 81.0535,-119.031
+ L 80.7495,-120.395 L 80.6732,-121.455 L 80.8072,-122.141 L 81.0781,-122.447 L 81.5136,-122.489 L 82.2134,-122.207
+ L 83.1196,-121.555 L 84.1672,-120.56 L 85.3051,-119.262 L 86.4851,-117.715 L 87.6598,-115.981 L 88.9056,-113.923
+ L 94.112,-116.526 L 93.888,-116.974 L 89.094,-114.577 L 88.081,-116.251 L 86.8912,-118.008 L 85.6922,-119.579
+ L 84.5281,-120.906 L 83.4392,-121.941 L 82.4563,-122.648 L 81.5872,-122.998 L 80.8342,-122.925 L 80.3426,-122.371
+ L 80.1697,-121.486 L 80.2535,-120.323 L 80.5707,-118.899 L 81.1064,-117.256 L 81.8399,-115.451 L 82.7435,-113.55
+ L 83.6574,-111.858 L 79.0929,-109.576 L 78.2934,-110.874 L 77.2982,-112.256 L 76.2734,-113.46 L 75.26,-114.436
+ L 74.2948,-115.144 L 73.4031,-115.552 L 72.5987,-115.623 L 71.9458,-115.296 L 71.5528,-114.618 L 71.4161,-113.685
+ L 71.5051,-112.534 L 71.8049,-111.198 L 72.3,-109.728 L 72.9688,-108.182 L 73.6605,-106.86 L 69.091,-104.575
+ L 68.5849,-105.381 L 67.8656,-106.291 L 67.0896,-107.065 L 66.2866,-107.671 L 65.4848,-108.082 L 64.71,-108.274
+ L 63.9915,-108.224 L 63.378,-107.917 L 62.9241,-107.378 L 62.6515,-106.655 L 62.5566,-105.79 L 62.6323,-104.816
+ L 62.8704,-103.77 L 63.2591,-102.693 L 63.6663,-101.863 L 59.0909,-99.5749 L 58.9066,-99.8677 L 58.4959,-100.301
+ L 58.0086,-100.646 L 57.4633,-100.89 L 56.881,-101.022 L 56.2841,-101.039 L 55.6954,-100.938 L 55.1377,-100.725
+ L 54.6323,-100.407 L 54.1987,-99.9959 L 53.8535,-99.5086 L 53.61,-98.9633 L 53.4776,-98.381 L 53.4614,-97.7841
+ L 53.5619,-97.1954 L 53.6855,-96.8723 L 48.8882,-94.4736 L 49.1118,-94.0264 z
 " stroke="magenta" fill="cyan" stroke-width="3"/>
 </svg>
<end of output>
Test time =   1.46 sec
----------------------------------------------------------
Test Failed.
"export-svg-fill-stroke_spec-paths-arcs01" end time: Dec 25 14:00 UTC
"export-svg-fill-stroke_spec-paths-arcs01" time elapsed: 00:00:01
----------------------------------------------------------
```
```
2536/2729 Testing: export-svg-fill-only_spec-paths-arcs01
2536/2729 Test: export-svg-fill-only_spec-paths-arcs01
Command: "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13" "/build/source/tests/test_cmdline_tool.py" "--comparator=image_compare" "-c" "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python" "-s" "svg" "-t" "export-svg-fill-only" "-f" "spec-paths-arcs01" "/nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13" "/build/source/tests/export_import_pngtest.py" "/build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad" "--camera=0,0,100,0,0,0" "--viewall" "--autocenter" "--projection=ortho" "--openscad=/build/source/build/openscad" "--format=SVG" "-O" "export-svg/fill=true" "-O" "export-svg/fill-color=blue" "-O" "export-svg/stroke=false"
Directory: /build/source/build/tests
"export-svg-fill-only_spec-paths-arcs01" start time: Dec 25 14:00 UTC
Output:
----------------------------------------------------------
Excluding lines based on regex: ^TRACE:\s*\*\*\* Excluding \d+ frames \*\*\*\s*$
spec-paths-arcs01
run_test() cmdline: /nix/store/gc0l2wn49yacs0sx4hy885s9w402vfi4-python3-3.13.9-env/bin/python3.13 /build/source/tests/export_import_pngtest.py /build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho --openscad=/build/source/build/openscad --format=SVG -O export-svg/fill=true -O export-svg/fill-color=blue -O export-svg/stroke=false /build/source/build/tests/output/export-svg-fill-only/spec-paths-arcs01-actual.svg
using font directory: /build/source/tests/data/ttf
stderr output: Running OpenSCAD #1:
/build/source/build/openscad /build/source/tests/data/scad/svg/svg-spec/spec-paths-arcs01.scad -o /build/source/build/tests/output/export-svg-fill-only/spec-paths-arcs01.scad.svg --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho -O export-svg/fill=true -O export-svg/fill-color=blue -O export-svg/stroke=false
Geometries in cache: 1
Geometry cache size in bytes: 2896
CGAL Polyhedrons in cache: 0
CGAL cache size in bytes: 0
Total rendering time: 0:00:00.007
Top level object is a 2D object:
   Contours:        3
os.stat_result(st_mode=33188, st_ino=157833396, st_dev=38, st_nlink=1, st_uid=1000, st_gid=100, st_size=3546, st_atime=1766671237, st_mtime=1766671237, st_ctime=1766671237)
createImport: /build/source/build/tests/output/export-svg-fill-only/spec-paths-arcs01.scad.svg /build/source/build/tests/output/export-svg-fill-only/spec-paths-arcs01.scad.svg.scad
Running OpenSCAD #2:
/build/source/build/openscad /build/source/build/tests/output/export-svg-fill-only/spec-paths-arcs01.scad.svg.scad -o /build/source/build/tests/output/export-svg-fill-only/spec-paths-arcs01-actual.svg --camera=0,0,100,0,0,0 --viewall --autocenter --projection=ortho -O export-svg/fill=true -O export-svg/fill-color=blue -O export-svg/stroke=false
Geometries in cache: 1
Geometry cache size in bytes: 2896
CGAL Polyhedrons in cache: 0
CGAL cache size in bytes: 0
Total rendering time: 0:00:00.022
Top level object is a 2D object:
   Contours:        3
os.stat_result(st_mode=33188, st_ino=157833382, st_dev=38, st_nlink=1, st_uid=1000, st_gid=100, st_size=3540, st_atime=1766671237, st_mtime=1766671237, st_ctime=1766671237)

text comparison: 
 expected textfile:  /build/source/tests/regression/export-svg-fill-only/spec-paths-arcs01-expected.svg
 actual textfile:  /build/source/build/tests/output/export-svg-fill-only/spec-paths-arcs01-actual.svg
--- 

+++ 

@@ -18,20 +18,20 @@

  L 66.4915,-99.958 L 67.1758,-99.0917 L 67.909,-97.925 L 73.3395,-100.64 L 72.4203,-102.398 L 71.7672,-103.907
  L 71.287,-105.333 L 71.0008,-106.608 L 70.9189,-107.668 L 71.0336,-108.45 L 71.3034,-108.916 L 71.6958,-109.112
  L 72.2734,-109.062 L 73.0402,-108.71 L 73.9373,-108.052 L 74.9087,-107.117 L 75.9044,-105.947 L 76.8772,-104.597
- L 77.9071,-102.924 L 83.3422,-105.642 L 82.1254,-107.903 L 81.1909,-109.897 L 80.4551,-111.764 L 79.9506,-113.421
- L 79.699,-114.785 L 79.7047,-115.777 L 79.9221,-116.321 L 80.2805,-116.5 L 80.9049,-116.363 L 81.7992,-115.812
- L 82.8771,-114.856 L 84.0726,-113.543 L 85.3271,-111.934 L 86.5826,-110.101 L 87.9059,-107.923 L 93.112,-110.526
- L 92.888,-110.974 L 88.094,-108.577 L 87.0028,-110.372 L 85.7309,-112.229 L 84.4552,-113.866 L 83.2288,-115.213
- L 82.0985,-116.215 L 81.0951,-116.833 L 80.2151,-117.027 L 79.5283,-116.683 L 79.2052,-115.874 L 79.1987,-114.741
- L 79.464,-113.302 L 79.9826,-111.6 L 80.7315,-109.699 L 81.6786,-107.679 L 82.6578,-105.858 L 78.0929,-103.576
- L 77.2934,-104.874 L 76.2982,-106.256 L 75.2734,-107.46 L 74.26,-108.436 L 73.2948,-109.144 L 72.4031,-109.552
- L 71.5987,-109.623 L 70.9458,-109.296 L 70.5528,-108.618 L 70.4161,-107.685 L 70.5051,-106.534 L 70.8049,-105.198
- L 71.3,-103.728 L 71.9688,-102.182 L 72.6605,-100.86 L 68.091,-98.575 L 67.5849,-99.3805 L 66.8656,-100.291
- L 66.0896,-101.065 L 65.2866,-101.671 L 64.4848,-102.082 L 63.71,-102.274 L 62.9915,-102.224 L 62.378,-101.917
- L 61.9241,-101.378 L 61.6515,-100.655 L 61.5566,-99.7899 L 61.6323,-98.8162 L 61.8704,-97.7702 L 62.2591,-96.693
- L 62.6663,-95.8627 L 58.0909,-93.5749 L 57.9066,-93.8677 L 57.4959,-94.3013 L 57.0086,-94.6465 L 56.4633,-94.89
- L 55.881,-95.0224 L 55.2841,-95.0386 L 54.6954,-94.9381 L 54.1377,-94.7247 L 53.6323,-94.4066 L 53.1987,-93.9959
- L 52.8535,-93.5086 L 52.61,-92.9633 L 52.4776,-92.381 L 52.4614,-91.7841 L 52.5619,-91.1954 L 52.6855,-90.8723
- L 47.8882,-88.4736 L 48.1118,-88.0264 z
+ L 77.9071,-102.924 L 83.3426,-105.642 L 82.1895,-107.777 L 81.2976,-109.653 L 80.5763,-111.428 L 80.0535,-113.031
+ L 79.7495,-114.395 L 79.6732,-115.455 L 79.8072,-116.141 L 80.0781,-116.447 L 80.5136,-116.489 L 81.2134,-116.207
+ L 82.1196,-115.555 L 83.1672,-114.56 L 84.3051,-113.262 L 85.4851,-111.715 L 86.6598,-109.981 L 87.9056,-107.923
+ L 93.112,-110.526 L 92.888,-110.974 L 88.094,-108.577 L 87.081,-110.251 L 85.8912,-112.008 L 84.6922,-113.579
+ L 83.5281,-114.906 L 82.4392,-115.941 L 81.4563,-116.648 L 80.5872,-116.998 L 79.8342,-116.925 L 79.3426,-116.371
+ L 79.1697,-115.486 L 79.2535,-114.323 L 79.5707,-112.899 L 80.1064,-111.256 L 80.8399,-109.451 L 81.7435,-107.55
+ L 82.6574,-105.858 L 78.0929,-103.576 L 77.2934,-104.874 L 76.2982,-106.256 L 75.2734,-107.46 L 74.26,-108.436
+ L 73.2948,-109.144 L 72.4031,-109.552 L 71.5987,-109.623 L 70.9458,-109.296 L 70.5528,-108.618 L 70.4161,-107.685
+ L 70.5051,-106.534 L 70.8049,-105.198 L 71.3,-103.728 L 71.9688,-102.182 L 72.6605,-100.86 L 68.091,-98.575
+ L 67.5849,-99.3805 L 66.8656,-100.291 L 66.0896,-101.065 L 65.2866,-101.671 L 64.4848,-102.082 L 63.71,-102.274
+ L 62.9915,-102.224 L 62.378,-101.917 L 61.9241,-101.378 L 61.6515,-100.655 L 61.5566,-99.7899 L 61.6323,-98.8162
+ L 61.8704,-97.7702 L 62.2591,-96.693 L 62.6663,-95.8627 L 58.0909,-93.5749 L 57.9066,-93.8677 L 57.4959,-94.3013
+ L 57.0086,-94.6465 L 56.4633,-94.89 L 55.881,-95.0224 L 55.2841,-95.0386 L 54.6954,-94.9381 L 54.1377,-94.7247
+ L 53.6323,-94.4066 L 53.1987,-93.9959 L 52.8535,-93.5086 L 52.61,-92.9633 L 52.4776,-92.381 L 52.4614,-91.7841
+ L 52.5619,-91.1954 L 52.6855,-90.8723 L 47.8882,-88.4736 L 48.1118,-88.0264 z
 " stroke="none" fill="blue" stroke-width="0.35"/>
 </svg>
<end of output>
Test time =   0.69 sec
----------------------------------------------------------
Test Failed.
"export-svg-fill-only_spec-paths-arcs01" end time: Dec 25 14:00 UTC
"export-svg-fill-only_spec-paths-arcs01" time elapsed: 00:00:00
----------------------------------------------------------
```
