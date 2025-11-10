From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use pname and version
Date: Mon, 10 Nov 2025 21:30:06 +0000
Message-ID: <460481.patch.2722f5002671@nixpkgs.nixlore.dev>
In-Reply-To: <460481@nixpkgs.nixlore.dev>
References: <460481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460481/commits/2722f5002671c81d242b9206fa511b267062e57b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix     |  1 -
 pkgs/by-name/ca/cables/package.nix              |  7 +++----
 pkgs/by-name/ca/capacities/package.nix          |  1 -
 pkgs/by-name/cl/clutter-gtk/package.nix         |  7 +++----
 pkgs/by-name/cl/clutter/package.nix             | 10 +++++-----
 pkgs/by-name/ed/edukai/package.nix              |  1 -
 pkgs/by-name/ed/eduli/package.nix               |  3 +--
 pkgs/by-name/fi/fira/package.nix                |  3 +--
 pkgs/by-name/ho/hol/package.nix                 |  2 +-
 pkgs/by-name/jn/jnr-posix/package.nix           |  4 ++--
 pkgs/by-name/me/meslo-lg/package.nix            | 11 +++++------
 pkgs/by-name/mo/monosat/package.nix             |  8 ++++++--
 pkgs/by-name/ms/msr/package.nix                 |  2 +-
 pkgs/by-name/na/nailgun/package.nix             |  1 -
 pkgs/by-name/ni/niff/package.nix                |  4 ++--
 pkgs/by-name/pu/pulseaudio-ctl/package.nix      |  7 +++----
 pkgs/by-name/qu/quivira/package.nix             |  2 +-
 pkgs/by-name/ra/ratman/package.nix              |  3 ++-
 pkgs/by-name/sc/scummvm/games.nix               |  2 +-
 pkgs/by-name/sw/sway/package.nix                |  3 +--
 pkgs/by-name/ta/talkfilters/package.nix         |  2 +-
 pkgs/by-name/va/vagrant/package.nix             |  1 -
 .../compilers/corretto/mk-corretto.nix          |  1 -
 pkgs/development/compilers/mozart/default.nix   | 17 ++++++++---------
 .../fast-query-parsers/default.nix              |  3 +--
 .../python-modules/hypothesis/default.nix       |  4 ++--
 .../python-modules/jinja2/default.nix           |  4 ++--
 .../python-modules/tensorflow/default.nix       |  8 +++++---
 .../vl-convert-python/default.nix               |  3 +--
 pkgs/development/tools/ocaml/cppo/default.nix   |  3 +--
 pkgs/os-specific/bsd/netbsd/pkgs/libc.nix       |  3 +--
 pkgs/os-specific/bsd/openbsd/pkgs/libc.nix      |  3 +--
 pkgs/os-specific/linux/acpi-call/default.nix    |  8 +++++---
 pkgs/tools/misc/html-proofer/default.nix        |  1 -
 34 files changed, 66 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index aec14488480b..7da9822d2b1c 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -174,7 +174,6 @@ rec {
     };
 
     meta = redshift.meta // {
-      name = "${pname}-${version}";
       longDescription = "Gammastep" + lib.removePrefix "Redshift" redshift.meta.longDescription;
       homepage = "https://gitlab.com/chinstrap/gammastep";
       mainProgram = "gammastep";
diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
index 5373e2bd7518..620ba21e47b4 100644
--- a/pkgs/by-name/ca/cables/package.nix
+++ b/pkgs/by-name/ca/cables/package.nix
@@ -8,7 +8,6 @@
 let
   pname = "cables";
   version = "0.8.0";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/cables-gl/cables_electron/releases/download/v${version}/cables-${version}-linux-x64.AppImage";
@@ -18,7 +17,7 @@ let
   appimageContents = appimageTools.extract {
     inherit pname version src;
     postExtract = ''
-      substituteInPlace $out/${pname}-${version}.desktop --replace 'Exec=AppRun' 'Exec=cables'
+      substituteInPlace $out/cables-${version}.desktop --replace 'Exec=AppRun' 'Exec=cables'
     '';
   };
 
@@ -27,8 +26,8 @@ appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${name}.desktop $out/share/applications/cables.desktop
-    install -m 444 -D ${appimageContents}/${name}.png $out/share/icons/hicolor/512x512/apps/cables.png
+    install -m 444 -D ${appimageContents}/cables-${version}.desktop $out/share/applications/cables.desktop
+    install -m 444 -D ${appimageContents}/cables-${version}.png $out/share/icons/hicolor/512x512/apps/cables.png
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index 7d2e6c68fd64..d6fe437de88d 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -8,7 +8,6 @@
 let
   pname = "capacities";
   version = "1.52.6";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://web.archive.org/web/20250519011655/https://capacities-desktop-app.fra1.cdn.digitaloceanspaces.com/capacities-${version}.AppImage";
diff --git a/pkgs/by-name/cl/clutter-gtk/package.nix b/pkgs/by-name/cl/clutter-gtk/package.nix
index 30a4607056c4..036171764216 100644
--- a/pkgs/by-name/cl/clutter-gtk/package.nix
+++ b/pkgs/by-name/cl/clutter-gtk/package.nix
@@ -12,15 +12,14 @@
 }:
 
 let
-  pname = "clutter-gtk";
   version = "1.8.4";
 in
-
 stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
+  pname = "clutter-gtk";
+  inherit version;
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";
+    url = "mirror://gnome/sources/clutter-gtk/${lib.versions.majorMinor version}/clutter-gtk-${version}.tar.xz";
     sha256 = "01ibniy4ich0fgpam53q252idm7f4fn5xg5qvizcfww90gn9652j";
   };
 
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index d4f6cf46fdc0..9b224902df09 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -25,14 +25,14 @@
 }:
 
 let
-  pname = "clutter";
   version = "1.26.4";
 in
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
+stdenv.mkDerivation {
+  pname = "clutter";
+  inherit version;
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";
+    url = "mirror://gnome/sources/clutter/${lib.versions.majorMinor version}/clutter-${version}.tar.xz";
     sha256 = "1rn4cd1an6a9dfda884aqpcwcgq8dgydpqvb19nmagw4b70zlj4b";
   };
 
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "clutter";
       versionPolicy = "odd-unstable";
     };
   };
diff --git a/pkgs/by-name/ed/edukai/package.nix b/pkgs/by-name/ed/edukai/package.nix
index 2e46cd0a0bdf..a9a3c9ec9374 100644
--- a/pkgs/by-name/ed/edukai/package.nix
+++ b/pkgs/by-name/ed/edukai/package.nix
@@ -9,7 +9,6 @@ stdenvNoCC.mkDerivation rec {
   version = "5.0";
 
   src = fetchzip {
-    name = "${pname}-${version}";
     url = "https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/edukai-${version}.zip";
     sha256 = "sha256-3+w9n6GJQg9+HfHYukC7tlm4GVs8vEOO23hrLw6qjTY=";
   };
diff --git a/pkgs/by-name/ed/eduli/package.nix b/pkgs/by-name/ed/eduli/package.nix
index 05d8325df41a..f4f547f43ba2 100644
--- a/pkgs/by-name/ed/eduli/package.nix
+++ b/pkgs/by-name/ed/eduli/package.nix
@@ -4,12 +4,11 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "eduli";
   version = "3.0";
 
   src = fetchzip {
-    name = "${pname}-${version}";
     url = "https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/MoeLI-3.0.zip";
     hash = "sha256-bDQtLugYPWwJJNusBLEJrgIVufocRK4NIR0CCGaTkyw=";
   };
diff --git a/pkgs/by-name/fi/fira/package.nix b/pkgs/by-name/fi/fira/package.nix
index 6c317c016808..67039b3c95ba 100644
--- a/pkgs/by-name/fi/fira/package.nix
+++ b/pkgs/by-name/fi/fira/package.nix
@@ -5,10 +5,9 @@
   fira-sans,
 }:
 
-symlinkJoin rec {
+symlinkJoin {
   pname = "fira";
   inherit (fira-sans) version;
-  name = "${pname}-${version}";
 
   paths = [
     fira-mono
diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
index aa3b75810fec..0ee51dd8a5c4 100644
--- a/pkgs/by-name/ho/hol/package.nix
+++ b/pkgs/by-name/ho/hol/package.nix
@@ -26,7 +26,7 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "${pname}-${version}";
+  inherit pname version;
 
   src = fetchurl {
     url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
diff --git a/pkgs/by-name/jn/jnr-posix/package.nix b/pkgs/by-name/jn/jnr-posix/package.nix
index 0199e379a154..92780b221d5a 100644
--- a/pkgs/by-name/jn/jnr-posix/package.nix
+++ b/pkgs/by-name/jn/jnr-posix/package.nix
@@ -18,8 +18,8 @@ let
   };
 
   deps = stdenv.mkDerivation {
-    name = "${pname}-${version}-deps";
-    inherit src;
+    pname = "deps-${pname}";
+    inherit src version;
 
     nativeBuildInputs = [
       jdk
diff --git a/pkgs/by-name/me/meslo-lg/package.nix b/pkgs/by-name/me/meslo-lg/package.nix
index 379f2ff92986..3a2689b8dcbe 100644
--- a/pkgs/by-name/me/meslo-lg/package.nix
+++ b/pkgs/by-name/me/meslo-lg/package.nix
@@ -4,23 +4,22 @@
   fetchurl,
   unzip,
 }:
-
-stdenv.mkDerivation rec {
-  version = "1.2.1";
-
+let
   pname = "meslo-lg";
+  version = "1.2.1";
 
   meslo-lg = fetchurl {
     url = "https://raw.githubusercontent.com/andreberg/Meslo-Font/09a431d546d211130352c28eb0466e5d7d5aeaf0/dist/v${version}/Meslo%20LG%20v${version}.zip";
-    name = "${pname}-${version}";
     sha256 = "1l08mxlzaz3i5bamnfr49s2k4k23vdm64b8nz2ha33ysimkbgg6h";
   };
 
   meslo-lg-dz = fetchurl {
     url = "https://raw.githubusercontent.com/andreberg/Meslo-Font/09a431d546d211130352c28eb0466e5d7d5aeaf0/dist/v${version}/Meslo%20LG%20DZ%20v${version}.zip";
-    name = "${pname}-${version}-dz";
     sha256 = "0lnbkrvcpgz9chnvix79j6fiz36wj6n46brb7b1746182rl1l875";
   };
+in
+stdenv.mkDerivation {
+  inherit pname version;
 
   nativeBuildInputs = [ unzip ];
 
diff --git a/pkgs/by-name/mo/monosat/package.nix b/pkgs/by-name/mo/monosat/package.nix
index 02a828ceb247..97a0e2cc5376 100644
--- a/pkgs/by-name/mo/monosat/package.nix
+++ b/pkgs/by-name/mo/monosat/package.nix
@@ -45,8 +45,12 @@ let
   '';
 
   core = stdenv.mkDerivation {
-    name = "${pname}-${version}";
-    inherit src patches;
+    inherit
+      pname
+      version
+      src
+      patches
+      ;
     postPatch = commonPostPatch + ''
       substituteInPlace CMakeLists.txt \
         --replace-fail "cmake_minimum_required(VERSION 3.02)" "cmake_minimum_required(VERSION 3.10)"
diff --git a/pkgs/by-name/ms/msr/package.nix b/pkgs/by-name/ms/msr/package.nix
index e99d2cec9736..19bda1c09a81 100644
--- a/pkgs/by-name/ms/msr/package.nix
+++ b/pkgs/by-name/ms/msr/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "20060208";
 
   src = fetchzip {
-    name = "${pname}-${version}";
+    inherit pname version;
     url = "http://www.etallen.com/msr/${pname}-${version}.src.tar.gz";
     hash = "sha256-e01qYWbOALkXp5NpexuVodMxA3EBySejJ6ZBpZjyT+E=";
   };
diff --git a/pkgs/by-name/na/nailgun/package.nix b/pkgs/by-name/na/nailgun/package.nix
index 94541e952287..ec5917aeae3d 100644
--- a/pkgs/by-name/na/nailgun/package.nix
+++ b/pkgs/by-name/na/nailgun/package.nix
@@ -69,7 +69,6 @@ symlinkJoin rec {
   pname = "nailgun";
   inherit client server version;
 
-  name = "${pname}-${version}";
   paths = [
     client
     server
diff --git a/pkgs/by-name/ni/niff/package.nix b/pkgs/by-name/ni/niff/package.nix
index 768d8b4047b7..ae8cbb5761a1 100644
--- a/pkgs/by-name/ni/niff/package.nix
+++ b/pkgs/by-name/ni/niff/package.nix
@@ -6,11 +6,11 @@
 }:
 
 let
-  pname = "niff";
   version = "0.1";
 in
 stdenv.mkDerivation {
-  name = "${pname}-${version}";
+  pname = "niff";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "FRidh";
diff --git a/pkgs/by-name/pu/pulseaudio-ctl/package.nix b/pkgs/by-name/pu/pulseaudio-ctl/package.nix
index 03a40c350078..eacacd24ad51 100644
--- a/pkgs/by-name/pu/pulseaudio-ctl/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-ctl/package.nix
@@ -21,11 +21,10 @@ let
     pulseaudio
   ];
   pname = "pulseaudio-ctl";
-
-in
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
   version = "1.70";
+in
+stdenv.mkDerivation {
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "graysky2";
diff --git a/pkgs/by-name/qu/quivira/package.nix b/pkgs/by-name/qu/quivira/package.nix
index 0649c5972fa5..b90e4fc6e068 100644
--- a/pkgs/by-name/qu/quivira/package.nix
+++ b/pkgs/by-name/qu/quivira/package.nix
@@ -4,7 +4,7 @@ let
   version = "4.1";
 in
 fetchurl {
-  name = "${pname}-${version}";
+  inherit pname version;
   url = "http://www.quivira-font.com/files/Quivira.otf";
 
   # Download the source file to a temporary directory so that $out can be a
diff --git a/pkgs/by-name/ra/ratman/package.nix b/pkgs/by-name/ra/ratman/package.nix
index ddb3289d9a32..d64617c44ab1 100644
--- a/pkgs/by-name/ra/ratman/package.nix
+++ b/pkgs/by-name/ra/ratman/package.nix
@@ -46,7 +46,8 @@ rustPlatform.buildRustPackage rec {
     sourceRoot = "${src.name}/ratman/dashboard";
 
     npmDeps = fetchNpmDeps {
-      name = "${pname}-${version}-npm-deps";
+      pname = "npm-deps-${pname}";
+      inherit version;
       src = "${src}/ratman/dashboard";
       hash = "sha256-47L4V/Vf8DK3q63MYw3x22+rzIN3UPD0N/REmXh5h3w=";
     };
diff --git a/pkgs/by-name/sc/scummvm/games.nix b/pkgs/by-name/sc/scummvm/games.nix
index 0275b50039da..9326b490c5e1 100644
--- a/pkgs/by-name/sc/scummvm/games.nix
+++ b/pkgs/by-name/sc/scummvm/games.nix
@@ -61,7 +61,7 @@ let
     in
     stdenv.mkDerivation (
       {
-        name = "${pname}-${version}";
+        inherit pname version;
 
         nativeBuildInputs = [ unzip ];
 
diff --git a/pkgs/by-name/sw/sway/package.nix b/pkgs/by-name/sw/sway/package.nix
index 39d0728c0848..ebfecee68ad4 100644
--- a/pkgs/by-name/sw/sway/package.nix
+++ b/pkgs/by-name/sw/sway/package.nix
@@ -46,10 +46,9 @@ let
     fi
   '';
 in
-symlinkJoin rec {
+symlinkJoin {
   pname = replaceStrings [ "-unwrapped" ] [ "" ] sway.pname;
   inherit (sway) version;
-  name = "${pname}-${version}";
 
   paths = (optional withBaseWrapper baseWrapper) ++ [ sway ];
 
diff --git a/pkgs/by-name/ta/talkfilters/package.nix b/pkgs/by-name/ta/talkfilters/package.nix
index 6222b80b159f..6b8202364c5e 100644
--- a/pkgs/by-name/ta/talkfilters/package.nix
+++ b/pkgs/by-name/ta/talkfilters/package.nix
@@ -10,7 +10,7 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "${pname}-${version}";
+  inherit pname version;
 
   src = fetchurl {
     url = "http://www.hyperrealm.com/${pname}/${pname}-${version}.tar.gz";
diff --git a/pkgs/by-name/va/vagrant/package.nix b/pkgs/by-name/va/vagrant/package.nix
index b7c3fb89c1ef..82e6deb1f162 100644
--- a/pkgs/by-name/va/vagrant/package.nix
+++ b/pkgs/by-name/va/vagrant/package.nix
@@ -27,7 +27,6 @@ let
   ruby = ruby_3_4;
 
   deps = bundlerEnv rec {
-    name = "${pname}-${version}";
     pname = "vagrant";
     inherit version;
 
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index b40c34167537..9fdc03d3059e 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -28,7 +28,6 @@ in
 jdk.overrideAttrs (
   finalAttrs: oldAttrs: {
     inherit pname version src;
-    name = "${pname}-${version}";
 
     nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
       jdk
diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
index d9f82898c8e7..e9f6c2f7fc80 100644
--- a/pkgs/development/compilers/mozart/default.nix
+++ b/pkgs/development/compilers/mozart/default.nix
@@ -16,17 +16,8 @@
 
 let
   stdenv = llvmPackages.stdenv;
-
-in
-stdenv.mkDerivation rec {
   pname = "mozart2";
   version = "2.0.1";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/mozart/mozart2/releases/download/v${version}/${name}-Source.zip";
-    sha256 = "1mad9z5yzzix87cdb05lmif3960vngh180s2mb66cj5gwh5h9dll";
-  };
 
   # This is a workaround to avoid using sbt.
   # I guess it is acceptable to fetch the bootstrapping compiler in binary form.
@@ -34,6 +25,14 @@ stdenv.mkDerivation rec {
     url = "https://github.com/layus/mozart2/releases/download/v2.0.0-beta.1/bootcompiler.jar";
     sha256 = "1hgh1a8hgzgr6781as4c4rc52m2wbazdlw3646s57c719g5xphjz";
   };
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://github.com/mozart/mozart2/releases/download/v${version}/${pname}-${version}-Source.zip";
+    sha256 = "1mad9z5yzzix87cdb05lmif3960vngh180s2mb66cj5gwh5h9dll";
+  };
 
   patches = [
     ./patch-limits.diff
diff --git a/pkgs/development/python-modules/fast-query-parsers/default.nix b/pkgs/development/python-modules/fast-query-parsers/default.nix
index 971a38394137..3ee5c99419d5 100644
--- a/pkgs/development/python-modules/fast-query-parsers/default.nix
+++ b/pkgs/development/python-modules/fast-query-parsers/default.nix
@@ -22,8 +22,7 @@ buildPythonPackage rec {
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    name = "${pname}-${version}";
+    inherit pname version src;
     hash = "sha256-kp5bCmHYMS/e8eM6HrRw0JlVaxwPscFGDLQ0PX4ZIC4=";
   };
 
diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 22b65220f4e4..dfe3b1127402 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -147,8 +147,8 @@ buildPythonPackage rec {
       # Forge look and feel of multi-output derivation as best as we can.
       #
       # Using 'outputs = [ "doc" ];' breaks a lot of assumptions.
-      name = "${pname}-${version}-doc";
-      inherit src pname version;
+      pname = "${pname}-doc";
+      inherit src version;
 
       postInstallSphinx = ''
         mv $out/share/doc/* $out/share/doc/python$pythonVersion-$pname-$version
diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
index ccd2577b09af..29a9d6c40881 100644
--- a/pkgs/development/python-modules/jinja2/default.nix
+++ b/pkgs/development/python-modules/jinja2/default.nix
@@ -58,8 +58,8 @@ buildPythonPackage rec {
     # Forge look and feel of multi-output derivation as best as we can.
     #
     # Using 'outputs = [ "doc" ];' breaks a lot of assumptions.
-    name = "${pname}-${version}-doc";
-    inherit src pname version;
+    pname = "${pname}-doc";
+    inherit src version;
 
     patches = [
       # Fix import of "sphinxcontrib-log-cabinet"
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 78c6a6bdf152..370ad401586f 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -211,7 +211,8 @@ let
   ]);
 
   rules_cc_darwin_patched = stdenv.mkDerivation {
-    name = "rules_cc-${pname}-${version}";
+    pname = "rules_cc-${pname}";
+    inherit version;
 
     src = _bazel-build.deps;
 
@@ -245,7 +246,8 @@ let
     '';
   };
   llvm-raw_darwin_patched = stdenv.mkDerivation {
-    name = "llvm-raw-${pname}-${version}";
+    pname = "llvm-raw-${pname}";
+    inherit version;
 
     src = _bazel-build.deps;
 
@@ -285,7 +287,7 @@ let
       _bazel-build;
 
   _bazel-build = buildBazelPackage.override { inherit stdenv; } {
-    name = "${pname}-${version}";
+    inherit pname version;
     #bazel = bazel_5;
     bazel = bazel;
 
diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
index 9455a6fe3109..00e83458a5b3 100644
--- a/pkgs/development/python-modules/vl-convert-python/default.nix
+++ b/pkgs/development/python-modules/vl-convert-python/default.nix
@@ -24,8 +24,7 @@ buildPythonPackage rec {
   patches = [ ./libffi-sys-system-feature.patch ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    name = "${pname}-${version}";
+    inherit pname version src;
     hash = "sha256-oPUpX7aMZBSsVujcXkIBNL8pk2JJ0RyBCwoVsuARkkQ=";
   };
 
diff --git a/pkgs/development/tools/ocaml/cppo/default.nix b/pkgs/development/tools/ocaml/cppo/default.nix
index 6a94480be688..2a1d0f7a5c11 100644
--- a/pkgs/development/tools/ocaml/cppo/default.nix
+++ b/pkgs/development/tools/ocaml/cppo/default.nix
@@ -49,8 +49,7 @@ else
   in
 
   stdenv.mkDerivation {
-
-    name = "${pname}-${version}";
+    inherit pname version;
 
     src = fetchFromGitHub {
       owner = "mjambon";
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
index 665c9ce8ec8b..e23ba1a4fd36 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
@@ -13,8 +13,7 @@
   version,
 }:
 
-symlinkJoin rec {
-  name = "${pname}-${version}";
+symlinkJoin {
   pname = "libc-netbsd";
   inherit version;
 
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
index b0362f434693..77a86619f0ba 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
@@ -13,8 +13,7 @@
   version,
 }:
 
-symlinkJoin rec {
-  name = "${pname}-${version}";
+symlinkJoin {
   pname = "libc-openbsd";
   inherit version;
 
diff --git a/pkgs/os-specific/linux/acpi-call/default.nix b/pkgs/os-specific/linux/acpi-call/default.nix
index 504b713b908d..8bfdb07eefe3 100644
--- a/pkgs/os-specific/linux/acpi-call/default.nix
+++ b/pkgs/os-specific/linux/acpi-call/default.nix
@@ -5,11 +5,13 @@
   kernel,
   kernelModuleMakeFlags,
 }:
-
-stdenv.mkDerivation rec {
+let
   pname = "acpi-call";
   version = "1.2.2";
-  name = "${pname}-${version}-${kernel.version}";
+in
+stdenv.mkDerivation {
+  inherit pname;
+  version = "${version}-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "nix-community";
diff --git a/pkgs/tools/misc/html-proofer/default.nix b/pkgs/tools/misc/html-proofer/default.nix
index 32d810ee4e41..315a5ceca612 100644
--- a/pkgs/tools/misc/html-proofer/default.nix
+++ b/pkgs/tools/misc/html-proofer/default.nix
@@ -6,7 +6,6 @@
 }:
 
 bundlerEnv rec {
-  name = "${pname}-${version}";
   pname = "html-proofer";
   version = (import ./gemset.nix).html-proofer.version;
 
