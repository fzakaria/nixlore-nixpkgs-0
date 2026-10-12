From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] scummvm: fix sources and modernize
Date: Mon, 12 Oct 2026 17:08:25 +0000
Message-ID: <573278.patch.a9e9f5c801c5@nixpkgs.nixlore.dev>
In-Reply-To: <573278@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278/commits/a9e9f5c801c5c413c6112cbe9495f9c3cbaba2f3
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Toma <62384384+TomaSajt@users.noreply.github.com>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scummvm/games.nix | 110 +++++++++++++-----------------
 1 file changed, 49 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/sc/scummvm/games.nix b/pkgs/by-name/sc/scummvm/games.nix
index 16819aabd2dc..bf33c526ddc5 100644
--- a/pkgs/by-name/sc/scummvm/games.nix
+++ b/pkgs/by-name/sc/scummvm/games.nix
@@ -2,40 +2,14 @@
   stdenv,
   lib,
   fetchurl,
+  copyDesktopItems,
   makeDesktopItem,
+  makeWrapper,
   unzip,
-  writeText,
   scummvm,
-  runtimeShell,
 }:
 
 let
-  desktopItem =
-    name: short: long: description:
-    makeDesktopItem {
-      categories = [
-        "Game"
-        "AdventureGame"
-      ];
-      comment = description;
-      desktopName = long;
-      exec = "@out@/bin/${short}";
-      genericName = description;
-      icon = "scummvm";
-      name = name;
-    };
-
-  run =
-    name: short: code:
-    writeText "${short}.sh" ''
-      #!${runtimeShell} -eu
-
-      exec ${scummvm}/bin/scummvm \
-        --path=@out@/share/${name} \
-        --fullscreen \
-        ${code}
-    '';
-
   generic =
     {
       plong,
@@ -63,37 +37,57 @@ let
       {
         inherit pname version;
 
-        nativeBuildInputs = [ unzip ];
+        __structuredAttrs = true;
+        strictDeps = true;
+
+        nativeBuildInputs = [
+          copyDesktopItems
+          makeWrapper
+          unzip
+        ];
 
         dontBuild = true;
         dontFixup = true;
 
         installPhase = ''
-          runHook preInstall
+           runHook preInstall
 
-          mkdir -p $out/bin $out/share/{applications,${pname},doc/${pname}}
+           mkdir -p $out/share/{${pname},doc/${pname}}
 
-          ${lib.concatStringsSep "\n" (map (f: "mv ${f} $out/share/doc/${pname}") docs)}
-          ${lib.concatStringsSep "\n" (map (f: "mv ${f} $out/share/${pname}") files)}
+          ${lib.concatMapStringsSep "\n" (f: "mv ${f} $out/share/doc/${pname}") docs}
+          ${lib.concatMapStringsSep "\n" (f: "mv ${f} $out/share/${pname}") files}
 
-          substitute ${run pname pshort pcode} $out/bin/${pshort} \
-            --subst-var out
-          substitute ${
-            desktopItem pname pshort plong description
-          }/share/applications/${pname}.desktop $out/share/applications/${pname}.desktop \
-            --subst-var out
+           makeWrapper ${lib.getExe scummvm} $out/bin/${pshort} \
+             --add-flags "--path=$out/share/${pname} --fullscreen ${pcode}"
 
-          chmod 0755 $out/bin/${pshort}
-
-          runHook postInstall
+           runHook postInstall
         '';
 
+        desktopItems = [
+          (makeDesktopItem {
+            name = pname;
+            desktopName = plong;
+            comment = description;
+            genericName = description;
+            exec = pshort;
+            icon = "${scummvm}/share/icons/hicolor/scalable/apps/org.scummvm.scummvm.svg";
+            categories = [
+              "Game"
+              "AdventureGame"
+            ];
+          })
+        ];
+
         meta = {
           homepage = "https://www.scummvm.org";
           license = lib.licenses.free; # refer to the readme for exact wording
-          maintainers = with lib.maintainers; [ peterhoeg ];
+          maintainers = with lib.maintainers; [
+            keenanweaver
+            peterhoeg
+          ];
           inherit description;
           inherit (scummvm.meta) platforms;
+          mainProgram = pshort;
         };
       }
       // attrs'
@@ -108,8 +102,8 @@ in
     description = "2D point-and-click science fiction thriller set in a bleak vision of the future";
     version = "1.2";
     src = fetchurl {
-      url = "mirror://sourceforge/scummvm/${pshort}-cd-${version}.zip";
-      sha256 = "14s5jz67kavm8l15gfm5xb7pbpn8azrv460mlxzzvdpa02a9n82k";
+      url = "https://downloads.scummvm.org/frs/extras/Beneath%20a%20Steel%20Sky/${pshort}-cd-${version}.zip";
+      hash = "sha256-UyCblADqtv1/pxUYsvNXyN51z+qlulcCRXWrecyXRZM=";
     };
     files = [ "sky.*" ];
   };
@@ -121,8 +115,8 @@ in
     description = "Fan game of the Broken Sword series";
     version = "1.0";
     src = fetchurl {
-      url = "mirror://sourceforge/scummvm/${pshort}-v${version}.zip";
-      sha256 = "0ivj1vflfpih5bs5a902mab88s4d77fwm3ya3fk7pammzc8gjqzz";
+      url = "https://downloads.scummvm.org/frs/extras/Broken%20Sword%202.5/${pshort}-v${version}.zip";
+      hash = "sha256-/2P5EPu1qnumG8qPyt05jWiElqoCJFX0KjBeR90Ockc=";
     };
     sourceRoot = ".";
     docs = [
@@ -138,16 +132,10 @@ in
     pcode = "drascula";
     description = "Spanish 2D classic point & click style adventure with tons of humor and an easy interface";
     version = "1.0";
-    # srcs = {
     src = fetchurl {
-      url = "mirror://sourceforge/scummvm/${pshort}-${version}.zip";
-      sha256 = "1pj29rpb754sn6a56f8brfv6f2m1p5qgaqik7d68pfi2bb5zccdp";
+      url = "https://downloads.scummvm.org/frs/extras/Drascula_%20The%20Vampire%20Strikes%20Back/${pshort}-${version}.zip";
+      hash = "sha256-tzH2y1oiuotMOzNi9XC5oQpntssLOVOUsZqUs25OQt4=";
     };
-    # audio = fetchurl {
-    # url = "mirror://sourceforge/scummvm/${pshort}-audio-flac-2.0.zip";
-    # sha256 = "1zmqhrby8f5sj1qy6xjdgkvk9wyhr3nw8ljrrl58fmxb83x1rryw";
-    # };
-    # };
     sourceRoot = ".";
     docs = [
       "readme.txt"
@@ -163,8 +151,8 @@ in
     description = "2D point-and-click cyberpunk top-down adventure game";
     version = "1.1";
     src = fetchurl {
-      url = "mirror://sourceforge/scummvm/${pshort}-cd-uk-${version}.zip";
-      sha256 = "0hh1p3rd7s0ckvri14lc6wdry9vv0vn4h4744v2n4zg63j8i6vsa";
+      url = "https://downloads.scummvm.org/frs/extras/Dreamweb/${pshort}-cd-uk-${version}.zip";
+      hash = "sha256-Sm8TkRzmfWLFJuQQSOwGeyefGzeMkhDzngzo0/K4AUI=";
     };
     sourceRoot = ".";
     docs = [ "license.txt" ];
@@ -182,8 +170,8 @@ in
     description = "2D point-and-click adventure game set in the 1940s";
     version = "1.1";
     src = fetchurl {
-      url = "mirror://sourceforge/scummvm/FOTAQ_Talkie-${version}.zip";
-      sha256 = "1a6q71q1dl9vvw2qqsxk5h1sv0gaqy6236zr5905w2is01gdsp52";
+      url = "https://downloads.scummvm.org/frs/extras/Flight%20of%20the%20Amazon%20Queen/FOTAQ_Talkie-${version}.zip";
+      hash = "sha256-olzdXgA6Cl5AKvmbIYzH6oGtAyyza4wF3zvRFnA42Kg=";
     };
     sourceRoot = ".";
     files = [ "*.1c" ];
@@ -196,8 +184,8 @@ in
     description = "2D point-and-click adventure game with a fantasy theme";
     version = "1.1";
     src = fetchurl {
-      url = "mirror://sourceforge/scummvm/lure-${version}.zip";
-      sha256 = "0201i70qcs1m797kvxjx3ygkhg6kcl5yf49sihba2ga8l52q45zk";
+      url = "https://downloads.scummvm.org/frs/extras/Lure%20of%20the%20Temptress/lure-${version}.zip";
+      hash = "sha256-8xeCRaFIPaEWjDoR5wtl0zw4nx9d9j1POjVohsGJAQg=";
     };
     docs = [
       "README"
