From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: hardcode pname, meta.description values
Date: Tue, 28 Oct 2025 00:24:05 +0000
Message-ID: <456336.patch.49d586197cb8@nixpkgs.nixlore.dev>
In-Reply-To: <456336@nixpkgs.nixlore.dev>
References: <456336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456336/commits/49d586197cb81d249eb0cf09b43cb057bd5a14f8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rakarrack/default.nix      |  2 +-
 pkgs/by-name/ca/cantarell-fonts/package.nix        |  2 +-
 pkgs/by-name/ca/catppuccin-kvantum/package.nix     | 10 ++++------
 pkgs/by-name/cl/classicube/package.nix             |  4 ++--
 pkgs/by-name/cs/csmith/package.nix                 |  6 +++---
 pkgs/by-name/cs/csv2odf/package.nix                |  2 +-
 pkgs/by-name/dc/dconf/package.nix                  |  2 +-
 pkgs/by-name/ea/eaglemode/package.nix              | 10 +++++-----
 pkgs/by-name/em/emuflight-configurator/package.nix | 14 +++++++-------
 pkgs/by-name/ex/exactaudiocopy/package.nix         |  6 +++---
 pkgs/by-name/gn/gnote/package.nix                  |  4 ++--
 pkgs/by-name/gn/gnubg/package.nix                  |  8 ++++----
 pkgs/by-name/go/go-jet/package.nix                 |  2 +-
 13 files changed, 35 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/audio/rakarrack/default.nix b/pkgs/applications/audio/rakarrack/default.nix
index 86b074ee6ca8..361dfea50b5e 100644
--- a/pkgs/applications/audio/rakarrack/default.nix
+++ b/pkgs/applications/audio/rakarrack/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   version = "0.6.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/rakarrack/${pname}-${version}.tar.bz2";
+    url = "mirror://sourceforge/rakarrack/rakarrack-${version}.tar.bz2";
     sha256 = "1rpf63pdn54c4yg13k7cb1w1c7zsvl97c4qxcpz41c8l91xd55kn";
   };
 
diff --git a/pkgs/by-name/ca/cantarell-fonts/package.nix b/pkgs/by-name/ca/cantarell-fonts/package.nix
index cf984f80286d..a0750bbd7e06 100644
--- a/pkgs/by-name/ca/cantarell-fonts/package.nix
+++ b/pkgs/by-name/ca/cantarell-fonts/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "cantarell-fonts";
     };
   };
 
diff --git a/pkgs/by-name/ca/catppuccin-kvantum/package.nix b/pkgs/by-name/ca/catppuccin-kvantum/package.nix
index 05c7e844a55e..e49abbcaf0ed 100644
--- a/pkgs/by-name/ca/catppuccin-kvantum/package.nix
+++ b/pkgs/by-name/ca/catppuccin-kvantum/package.nix
@@ -6,10 +6,8 @@
   accent ? "blue",
   variant ? "frappe",
 }:
-let
-  pname = "catppuccin-kvantum";
-in
-lib.checkListOfEnum "${pname}: theme accent"
+
+lib.checkListOfEnum "catppuccin-kvantum: theme accent"
   [
     "blue"
     "flamingo"
@@ -28,11 +26,11 @@ lib.checkListOfEnum "${pname}: theme accent"
   ]
   [ accent ]
   lib.checkListOfEnum
-  "${pname}: color variant" [ "latte" "frappe" "macchiato" "mocha" ] [ variant ]
+  "catppuccin-kvantum: color variant" [ "latte" "frappe" "macchiato" "mocha" ] [ variant ]
 
   stdenvNoCC.mkDerivation
   {
-    inherit pname;
+    pname = "catppuccin-kvantum";
     version = "0-unstable-2025-08-18";
 
     src = fetchFromGitHub {
diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix
index dd5beefbafe6..0977ea484257 100644
--- a/pkgs/by-name/cl/classicube/package.nix
+++ b/pkgs/by-name/cl/classicube/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      desktopName = pname;
+      name = "ClassiCube";
+      desktopName = "ClassiCube";
       genericName = "Sandbox Block Game";
       exec = "ClassiCube";
       icon = "CCicon";
diff --git a/pkgs/by-name/cs/csmith/package.nix b/pkgs/by-name/cs/csmith/package.nix
index bdcda4e57885..c9270e1009e2 100644
--- a/pkgs/by-name/cs/csmith/package.nix
+++ b/pkgs/by-name/cs/csmith/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "2.3.0";
 
   src = fetchurl {
-    url = "https://embed.cs.utah.edu/csmith/${pname}-${version}.tar.gz";
+    url = "https://embed.cs.utah.edu/csmith/csmith-${version}.tar.gz";
     sha256 = "1mb5zgixsyf86slggs756k8a5ddmj980md3ic9sa1y75xl5cqizj";
   };
 
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     substituteInPlace $out/bin/compiler_test.pl \
-      --replace '$CSMITH_HOME/runtime' $out/include/${pname}-${version} \
-      --replace ' ''${CSMITH_HOME}/runtime' " $out/include/${pname}-${version}" \
+      --replace '$CSMITH_HOME/runtime' $out/include/csmith-${version} \
+      --replace ' ''${CSMITH_HOME}/runtime' " $out/include/csmith-${version}" \
       --replace '$CSMITH_HOME/src/csmith' $out/bin/csmith
 
     substituteInPlace $out/bin/launchn.pl \
diff --git a/pkgs/by-name/cs/csv2odf/package.nix b/pkgs/by-name/cs/csv2odf/package.nix
index 50643f2c2c17..f6e2f7459303 100644
--- a/pkgs/by-name/cs/csv2odf/package.nix
+++ b/pkgs/by-name/cs/csv2odf/package.nix
@@ -10,7 +10,7 @@ python3.pkgs.buildPythonApplication rec {
   format = "pyproject";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/${pname}/${pname}-${version}/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/project/csv2odf/csv2odf-${version}/csv2odf-${version}.tar.gz";
     sha256 = "09l0yfay89grjdzap2h11f0hcyn49np5zizg2yyp2aqgjs8ki57p";
   };
 
diff --git a/pkgs/by-name/dc/dconf/package.nix b/pkgs/by-name/dc/dconf/package.nix
index 916d5551f93c..636a175a955a 100644
--- a/pkgs/by-name/dc/dconf/package.nix
+++ b/pkgs/by-name/dc/dconf/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional withDocs "devdoc";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/dconf/${lib.versions.majorMinor version}/dconf-${version}.tar.xz";
     sha256 = "0cs5nayg080y8pb9b7qccm1ni8wkicdmqp1jsgc22110r6j24zyg";
   };
 
diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
index 9f240d0d3295..0e0f2da315d4 100644
--- a/pkgs/by-name/ea/eaglemode/package.nix
+++ b/pkgs/by-name/ea/eaglemode/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   version = "0.96.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/eaglemode/${pname}-${version}.tar.bz2";
+    url = "mirror://sourceforge/eaglemode/eaglemode-${version}.tar.bz2";
     hash = "sha256:1al5n2mcjp0hmsvi4hsdmzd7i0id5i3255xplk0il1nmzydh312a";
   };
 
@@ -109,16 +109,16 @@ stdenv.mkDerivation rec {
       wrapProgram $out/bin/eaglemode --set EM_DIR "$out" --prefix LD_LIBRARY_PATH : "$out/lib" --prefix PATH : "${runtimeDeps}"
       for i in 32 48 96; do
         mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
-        ln -s $out/res/icons/${pname}$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/${pname}.png
+        ln -s $out/res/icons/eaglemode$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/eaglemode.png
       done
       runHook postInstall
     '';
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = pname;
+      name = "eaglemode";
+      exec = "eaglemode";
+      icon = "eaglemode";
       desktopName = "Eagle Mode";
       genericName = meta.description;
       categories = [
diff --git a/pkgs/by-name/em/emuflight-configurator/package.nix b/pkgs/by-name/em/emuflight-configurator/package.nix
index 86979a6cec62..01da3c216d8e 100644
--- a/pkgs/by-name/em/emuflight-configurator/package.nix
+++ b/pkgs/by-name/em/emuflight-configurator/package.nix
@@ -32,19 +32,19 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    mkdir -p $out/bin $out/share/${pname}
+    mkdir -p $out/bin $out/share/emuflight-configurator
 
-    cp -r . $out/share/${pname}/
-    install -m 444 -D icon/emu_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
+    cp -r . $out/share/emuflight-configurator/
+    install -m 444 -D icon/emu_icon_128.png $out/share/icons/hicolor/128x128/apps/emuflight-configurator.png
 
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/share/${pname}
+    makeWrapper ${nwjs}/bin/nw $out/bin/emuflight-configurator --add-flags $out/share/emuflight-configurator
   '';
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = pname;
+      name = "emuflight-configurator";
+      exec = "emuflight-configurator";
+      icon = "emuflight-configurator";
       comment = "Emuflight configuration tool";
       desktopName = "Emuflight Configurator";
       genericName = "Flight controller configuration tool";
diff --git a/pkgs/by-name/ex/exactaudiocopy/package.nix b/pkgs/by-name/ex/exactaudiocopy/package.nix
index f4740b86bf12..896794dd9488 100644
--- a/pkgs/by-name/ex/exactaudiocopy/package.nix
+++ b/pkgs/by-name/ex/exactaudiocopy/package.nix
@@ -65,8 +65,8 @@ let
   '';
 
   desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
+    name = "exact-audio-copy";
+    exec = "exact-audio-copy";
     comment = "Audio Grabber for CDs";
     desktopName = "Exact Audio Copy";
     categories = [
@@ -77,7 +77,7 @@ let
   };
 in
 symlinkJoin {
-  name = "${pname}-${version}";
+  name = "exact-audio-copy-${version}";
 
   paths = [
     wrapper
diff --git a/pkgs/by-name/gn/gnote/package.nix b/pkgs/by-name/gn/gnote/package.nix
index fe7eae9a508d..d2d1117b9160 100644
--- a/pkgs/by-name/gn/gnote/package.nix
+++ b/pkgs/by-name/gn/gnote/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   version = "48.2";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnote/${lib.versions.major version}/gnote-${version}.tar.xz";
     hash = "sha256-PIFooZ3mWJ+56O4RmkRUISOUHB6XSK79NooCjmclx4E=";
   };
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gnote";
     };
   };
 
diff --git a/pkgs/by-name/gn/gnubg/package.nix b/pkgs/by-name/gn/gnubg/package.nix
index d682af7778e4..cd4245d65378 100644
--- a/pkgs/by-name/gn/gnubg/package.nix
+++ b/pkgs/by-name/gn/gnubg/package.nix
@@ -42,11 +42,11 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       desktopName = "GNU Backgammon";
-      name = pname;
+      name = "gnubg";
       genericName = "Backgammon";
-      comment = meta.description;
-      exec = pname;
-      icon = pname;
+      comment = "World class backgammon application";
+      exec = "gnubg";
+      icon = "gnubg";
       categories = [
         "Game"
         "GTK"
diff --git a/pkgs/by-name/go/go-jet/package.nix b/pkgs/by-name/go/go-jet/package.nix
index e4e3e054ab96..c00396811e7d 100644
--- a/pkgs/by-name/go/go-jet/package.nix
+++ b/pkgs/by-name/go/go-jet/package.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
   version = "2.13.0";
 
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "go-jet";
     repo = "jet";
     rev = "v${version}";
     sha256 = "sha256-abk/mcukxIgAD9Oxh3H4+xrSoY30aW7EXZxEXXlriHA=";
