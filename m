From: "spacedough" <89592395+spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geogebra6: 6-0-794-0 -> 6-0-804-0, darwin 6-0-938-0
Date: Mon, 07 Dec 2026 23:47:35 +0000
Message-ID: <599010.patch.43a4423ad610@nixpkgs.nixlore.dev>
In-Reply-To: <599010@nixpkgs.nixlore.dev>
References: <599010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599010/commits/43a4423ad6107053a8f2c8f5bfca9d82cd5faf06
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux and macOS builds of Classic 6 are no longer in sync: the Linux
build stopped at 6-0-804-0 in October 2023, while the macOS build is still
updated weekly. Give the darwin package its own version so both platforms
can be current instead of pinning both to the same number.

Refresh both archive.org fallbacks as well. download.geogebra.org keeps
only the last four builds, so without a snapshot the darwin package would
stop building within a month of each release.

Download directory: https://download.geogebra.org/installers/6.0/

Assisted-by: opencode (DeepSeek V4.1 Flash Free)
---
 pkgs/by-name/ge/geogebra6/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
index be112c9dc76d..b48cae4e2a30 100644
--- a/pkgs/by-name/ge/geogebra6/package.nix
+++ b/pkgs/by-name/ge/geogebra6/package.nix
@@ -9,7 +9,11 @@
 }:
 let
   pname = "geogebra";
-  version = "6-0-794-0";
+  version = "6-0-804-0";
+  # The Linux builds of Classic 6 stopped at 6-0-804-0 (October 2023), while the
+  # macOS builds are still updated weekly, so the two platforms cannot share a
+  # version any more.
+  darwinVersion = "6-0-938-0";
 
   srcIcon = geogebra.srcIcon;
   desktopItem = geogebra.desktopItem;
@@ -41,9 +45,9 @@ let
     src = fetchurl {
       urls = [
         "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
-        "https://web.archive.org/web/20230824011801/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
+        "https://web.archive.org/web/20250608095243/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
       ];
-      hash = "sha256-sNCq1Xcx/Y5r+SIRiqQYcG9dVsfIC2Ef5KJf+tgfxC8=";
+      hash = "sha256-EU5Tf62TIuGujr34qnNORzs8Zqnx2YxaHsX6Vdbqm9c=";
     };
 
     dontConfigure = true;
@@ -73,14 +77,15 @@ let
   };
 
   darwinPkg = stdenv.mkDerivation {
-    inherit pname version;
+    inherit pname;
+    version = darwinVersion;
 
     src = fetchurl {
       urls = [
-        "https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
-        "https://web.archive.org/web/20230824012900/https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
+        "https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${darwinVersion}.zip"
+        "https://web.archive.org/web/20261207234414/https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${darwinVersion}.zip"
       ];
-      hash = "sha256-CrSoKAjXiejfJHyv8wIpcRr2d8u/50HnatiDm1CdnGQ=";
+      hash = "sha256-zm1ycwP3XrU9iYvRTsO1W7QvAgooGMUdkxSLHdeD3hk=";
     };
 
     dontUnpack = true;
