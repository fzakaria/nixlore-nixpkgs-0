From: "Bart Louwers" <bart@emeel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-artwork.wallpapers: render simple-blue and simple-dark-gray at 5120x2880
Date: Mon, 12 Oct 2026 21:59:59 +0000
Message-ID: <573404.patch.edc0e9edc26a@nixpkgs.nixlore.dev>
In-Reply-To: <573404@nixpkgs.nixlore.dev>
References: <573404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573404/commits/edc0e9edc26aae9fd071a1e8380b3b7fb96467fc
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default GNOME wallpapers (also used by Cinnamon and Pantheon) are
1920x1080 PNGs from 2016 and look blurry on HiDPI screens.
NixOS/nixos-artwork is archived, so add vector recreations here and
render them at build time with resvg.

The background gradients are fitted to the original PNGs, and the
snowflake is the official logomark from NixOS/branding (CC BY 4.0).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/data/misc/nixos-artwork/wallpapers.nix   | 31 +++++----
 .../nixos-artwork/wallpapers/simple-blue.svg  | 67 +++++++++++++++++++
 .../wallpapers/simple-dark-gray.svg           | 56 ++++++++++++++++
 3 files changed, 140 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/data/misc/nixos-artwork/wallpapers/simple-blue.svg
 create mode 100644 pkgs/data/misc/nixos-artwork/wallpapers/simple-dark-gray.svg

diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index c9c1c480a87f..d57c382b556f 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -2,9 +2,18 @@
   lib,
   stdenv,
   fetchurl,
+  runCommand,
+  resvg,
 }:
 
 let
+  # Renders an SVG source from ./wallpapers to a 5120x2880 PNG.
+  renderSvg =
+    name: svg:
+    runCommand name { nativeBuildInputs = [ resvg ]; } ''
+      resvg --skip-system-fonts --width 5120 --height 2880 ${svg} $out
+    '';
+
   mkNixBackground =
     {
       pname,
@@ -410,26 +419,20 @@ rec {
 
   simple-blue = mkNixBackground {
     pname = "simple-blue";
-    version = "2016-02-19";
+    version = "2026-10-12";
     description = "Simple blue background for Nix";
-    src = fetchurl {
-      url = "https://raw.githubusercontent.com/NixOS/nixos-artwork/766f10e0c93cb1236a85925a089d861b52ed2905/wallpapers/nix-wallpaper-simple-blue.png";
-      hash = "sha256-utrcjzfeJoFOpUbFY2eIUNCKy5rjLt57xIoUUssJmdI=";
-    };
-    dimensions = "1920x1080";
-    license = lib.licenses.cc0;
+    src = renderSvg "nix-wallpaper-simple-blue.png" ./wallpapers/simple-blue.svg;
+    dimensions = "5120x2880";
+    license = lib.licenses.cc-by-40;
   };
 
   simple-dark-gray = mkNixBackground {
     pname = "simple-dark-gray";
-    version = "2016-02-19";
+    version = "2026-10-12";
     description = "Simple dark gray background for Nix";
-    src = fetchurl {
-      url = "https://raw.githubusercontent.com/NixOS/nixos-artwork/766f10e0c93cb1236a85925a089d861b52ed2905/wallpapers/nix-wallpaper-simple-dark-gray.png";
-      hash = "sha256-JaLHdBxwrphKVherDVe5fgh+3zqUtpcwuNbjwrBlAok=";
-    };
-    dimensions = "1920x1080";
-    license = lib.licenses.cc0;
+    src = renderSvg "nix-wallpaper-simple-dark-gray.png" ./wallpapers/simple-dark-gray.svg;
+    dimensions = "5120x2880";
+    license = lib.licenses.cc-by-40;
   };
 
   simple-dark-gray-bootloader = mkNixBackground {
diff --git a/pkgs/data/misc/nixos-artwork/wallpapers/simple-blue.svg b/pkgs/data/misc/nixos-artwork/wallpapers/simple-blue.svg
new file mode 100644
index 000000000000..91401136591e
--- /dev/null
+++ b/pkgs/data/misc/nixos-artwork/wallpapers/simple-blue.svg
@@ -0,0 +1,67 @@
+<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080">
+  <!--
+    NixOS "simple-blue" wallpaper.
+
+    Vector recreation of nix-wallpaper-simple-blue.png (1920x1080, 2016) from the
+    archived NixOS/nixos-artwork repository, so that it can be rendered at
+    any resolution.
+
+    The background gradient is fitted to the original PNG:
+      colour(t) = #3a4ba0 + (rgb(79.38, 117.82, 181.64) - #3a4ba0) * (1 - t)^3.55
+      with t = distance from the centre / 614
+
+    "NixOS Logomark" (nixos-logomark-white-flat-none) by Simon Frankau,
+    Tim Cuthbertson and Daniel Baker (maintained by the NixOS Marketing Team),
+    from https://github.com/NixOS/branding/tree/24f982b224936c2dcadaa6c8c52fba80d19b12d2,
+    licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
+    Changes: scaled, centred and knocked out of a white disc.
+  -->
+  <defs>
+    <radialGradient id="background" gradientUnits="userSpaceOnUse" cx="960" cy="540" r="614">
+      <stop offset="0.0000" stop-color="#4f76b6"/>
+      <stop offset="0.0417" stop-color="#4c70b3"/>
+      <stop offset="0.0833" stop-color="#4a6ab0"/>
+      <stop offset="0.1250" stop-color="#4766ad"/>
+      <stop offset="0.1667" stop-color="#4561ab"/>
+      <stop offset="0.2083" stop-color="#435ea9"/>
+      <stop offset="0.2500" stop-color="#425aa8"/>
+      <stop offset="0.2917" stop-color="#4058a6"/>
+      <stop offset="0.3333" stop-color="#3f55a5"/>
+      <stop offset="0.3750" stop-color="#3e53a4"/>
+      <stop offset="0.4167" stop-color="#3d51a3"/>
+      <stop offset="0.4583" stop-color="#3c50a2"/>
+      <stop offset="0.5000" stop-color="#3c4fa2"/>
+      <stop offset="0.5417" stop-color="#3b4ea1"/>
+      <stop offset="0.5833" stop-color="#3b4da1"/>
+      <stop offset="0.6250" stop-color="#3b4ca1"/>
+      <stop offset="0.6667" stop-color="#3a4ca0"/>
+      <stop offset="0.7083" stop-color="#3a4ca0"/>
+      <stop offset="0.7500" stop-color="#3a4ba0"/>
+    </radialGradient>
+    <g id="logomark" transform="translate(960 540) scale(0.04774306)">
+      <polygon points="-624.0 249.4153162899184 -496.0 27.712812921102 63.99999999999994 997.6612651596733 -192.00000000000006 997.6612651596733 -320.00000000000017 775.9587617908571 -448.00000000000034 997.6612651596732 -576.0000000000003 997.6612651596732 -640.0000000000003 886.8100134752651 -448.0000000000001 554.2562584220408"/>
+      <polygon points="-528.0000000000001 -415.6921938165305 -272.0 -415.69219381653056 -832.0 554.2562584220408 -960.0 332.55375505322456 -832.0000000000001 110.85125168440817 -1088.0 110.85125168440794 -1152.0 -1.7053025658242404e-13 -1088.0 -110.85125168440834 -704.0000000000001 -110.85125168440811"/>
+      <polygon points="95.99999999999983 -665.1075101064489 223.99999999999991 -443.4050067376326 -896.0000000000001 -443.40500673763245 -768.0000000000001 -665.1075101064487 -512.0000000000001 -665.1075101064489 -640.0 -886.8100134752652 -576.0 -997.6612651596733 -448.0 -997.6612651596733 -256.0000000000001 -665.1075101064489"/>
+      <polygon points="624.0 -249.41531628991848 496.0 -27.71281292110206 -64.00000000000007 -997.6612651596733 191.99999999999994 -997.6612651596733 320.00000000000006 -775.9587617908571 448.0000000000002 -997.6612651596732 576.0000000000002 -997.6612651596733 640.0000000000002 -886.8100134752652 448.00000000000006 -554.2562584220408"/>
+      <polygon points="528.0000000000002 415.6921938165302 272.00000000000017 415.69219381653045 831.9999999999998 -554.2562584220411 959.9999999999999 -332.5537550532249 832.0000000000001 -110.85125168440845 1088.0 -110.8512516844084 1152.0 -2.8421709430404007e-13 1088.0 110.85125168440794 704.0000000000001 110.85125168440788"/>
+      <polygon points="-96.0 665.1075101064489 -224.00000000000009 443.40500673763256 896.0 443.4050067376328 768.0 665.107510106449 511.9999999999999 665.1075101064491 639.9999999999997 886.8100134752656 575.9999999999997 997.6612651596736 447.99999999999966 997.6612651596737 255.9999999999999 665.107510106449"/>
+    </g>
+    <mask id="cutout" maskUnits="userSpaceOnUse" x="0" y="0" width="1920" height="1080">
+      <rect width="1920" height="1080" fill="#fff"/>
+      <use href="#logomark" fill="#000"/>
+    </mask>
+    <filter id="shadow" x="-50%" y="-50%" width="200%" height="200%" color-interpolation-filters="sRGB">
+      <feGaussianBlur in="SourceAlpha" stdDeviation="6" result="blur"/>
+      <feFlood flood-color="#000" flood-opacity="0.18"/>
+      <feComposite in2="blur" operator="in"/>
+      <feMerge>
+        <feMergeNode/>
+        <feMergeNode in="SourceGraphic"/>
+      </feMerge>
+    </filter>
+  </defs>
+  <rect width="1920" height="1080" fill="url(#background)"/>
+  <g filter="url(#shadow)">
+    <circle cx="960" cy="540" r="66" fill="#fff" mask="url(#cutout)"/>
+  </g>
+</svg>
diff --git a/pkgs/data/misc/nixos-artwork/wallpapers/simple-dark-gray.svg b/pkgs/data/misc/nixos-artwork/wallpapers/simple-dark-gray.svg
new file mode 100644
index 000000000000..0081ac7a4e43
--- /dev/null
+++ b/pkgs/data/misc/nixos-artwork/wallpapers/simple-dark-gray.svg
@@ -0,0 +1,56 @@
+<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080">
+  <!--
+    NixOS "simple-dark-gray" wallpaper.
+
+    Vector recreation of nix-wallpaper-simple-dark-gray.png (1920x1080, 2016) from the
+    archived NixOS/nixos-artwork repository, so that it can be rendered at
+    any resolution.
+
+    The background gradient is fitted to the original PNG:
+      colour(t) = #2f302f + (rgb(85.36, 81.22, 81.46) - #2f302f) * (1 - t)^1.91
+      with t = distance from the centre / 590
+
+    "NixOS Logomark" (nixos-logomark-white-flat-none) by Simon Frankau,
+    Tim Cuthbertson and Daniel Baker (maintained by the NixOS Marketing Team),
+    from https://github.com/NixOS/branding/tree/24f982b224936c2dcadaa6c8c52fba80d19b12d2,
+    licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
+    Changes: scaled and centred.
+  -->
+  <defs>
+    <radialGradient id="background" gradientUnits="userSpaceOnUse" cx="960" cy="540" r="590">
+      <stop offset="0.0000" stop-color="#555151"/>
+      <stop offset="0.0417" stop-color="#524f4f"/>
+      <stop offset="0.0833" stop-color="#4f4c4c"/>
+      <stop offset="0.1250" stop-color="#4d4a4a"/>
+      <stop offset="0.1667" stop-color="#4a4747"/>
+      <stop offset="0.2083" stop-color="#484545"/>
+      <stop offset="0.2500" stop-color="#454343"/>
+      <stop offset="0.2917" stop-color="#434141"/>
+      <stop offset="0.3333" stop-color="#413f3f"/>
+      <stop offset="0.3750" stop-color="#3f3e3d"/>
+      <stop offset="0.4167" stop-color="#3d3c3b"/>
+      <stop offset="0.4583" stop-color="#3b3a3a"/>
+      <stop offset="0.5000" stop-color="#393938"/>
+      <stop offset="0.5417" stop-color="#383737"/>
+      <stop offset="0.5833" stop-color="#363635"/>
+      <stop offset="0.6250" stop-color="#353534"/>
+      <stop offset="0.6667" stop-color="#343433"/>
+      <stop offset="0.7083" stop-color="#333332"/>
+      <stop offset="0.7500" stop-color="#323231"/>
+      <stop offset="0.7917" stop-color="#313231"/>
+      <stop offset="0.8333" stop-color="#303130"/>
+      <stop offset="0.8750" stop-color="#303130"/>
+      <stop offset="0.9167" stop-color="#2f302f"/>
+    </radialGradient>
+    <g id="logomark" transform="translate(960 540) scale(0.04600694)">
+      <polygon points="-624.0 249.4153162899184 -496.0 27.712812921102 63.99999999999994 997.6612651596733 -192.00000000000006 997.6612651596733 -320.00000000000017 775.9587617908571 -448.00000000000034 997.6612651596732 -576.0000000000003 997.6612651596732 -640.0000000000003 886.8100134752651 -448.0000000000001 554.2562584220408"/>
+      <polygon points="-528.0000000000001 -415.6921938165305 -272.0 -415.69219381653056 -832.0 554.2562584220408 -960.0 332.55375505322456 -832.0000000000001 110.85125168440817 -1088.0 110.85125168440794 -1152.0 -1.7053025658242404e-13 -1088.0 -110.85125168440834 -704.0000000000001 -110.85125168440811"/>
+      <polygon points="95.99999999999983 -665.1075101064489 223.99999999999991 -443.4050067376326 -896.0000000000001 -443.40500673763245 -768.0000000000001 -665.1075101064487 -512.0000000000001 -665.1075101064489 -640.0 -886.8100134752652 -576.0 -997.6612651596733 -448.0 -997.6612651596733 -256.0000000000001 -665.1075101064489"/>
+      <polygon points="624.0 -249.41531628991848 496.0 -27.71281292110206 -64.00000000000007 -997.6612651596733 191.99999999999994 -997.6612651596733 320.00000000000006 -775.9587617908571 448.0000000000002 -997.6612651596732 576.0000000000002 -997.6612651596733 640.0000000000002 -886.8100134752652 448.00000000000006 -554.2562584220408"/>
+      <polygon points="528.0000000000002 415.6921938165302 272.00000000000017 415.69219381653045 831.9999999999998 -554.2562584220411 959.9999999999999 -332.5537550532249 832.0000000000001 -110.85125168440845 1088.0 -110.8512516844084 1152.0 -2.8421709430404007e-13 1088.0 110.85125168440794 704.0000000000001 110.85125168440788"/>
+      <polygon points="-96.0 665.1075101064489 -224.00000000000009 443.40500673763256 896.0 443.4050067376328 768.0 665.107510106449 511.9999999999999 665.1075101064491 639.9999999999997 886.8100134752656 575.9999999999997 997.6612651596736 447.99999999999966 997.6612651596737 255.9999999999999 665.107510106449"/>
+    </g>
+  </defs>
+  <rect width="1920" height="1080" fill="url(#background)"/>
+  <use href="#logomark" fill="#fff"/>
+</svg>
