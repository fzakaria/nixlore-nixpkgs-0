From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove periklis
Date: Sat, 06 Dec 2025 17:29:24 +0000
Message-ID: <468478.patch.fa9a1e0bd456@nixpkgs.nixlore.dev>
In-Reply-To: <468478@nixpkgs.nixlore.dev>
References: <468478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468478/commits/fa9a1e0bd4561144e3d29721a75add633b0466c8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No nixpkgs activity in the past year.

Has not responded in issues they were pinged in for two years, per Aleksanaa
(I have not verified this myself):
https://github.com/NixOS/nixpkgs/issues?q=sort%3Acreated-desc%20is%3Aissue%20involves%3Aperiklis.

I also removed "with lib;" from meta where I saw it.
---
 maintainers/maintainer-list.nix                         | 6 ------
 pkgs/applications/virtualization/docker/default.nix     | 1 -
 pkgs/by-name/lg/lguf-brightness/package.nix             | 2 +-
 pkgs/by-name/sk/skhd/package.nix                        | 1 -
 pkgs/development/libraries/qt-5/modules/qtbase.nix      | 1 -
 pkgs/development/libraries/qt-5/modules/qtmacextras.nix | 2 +-
 pkgs/development/libraries/qt-5/modules/qtwebkit.nix    | 4 +---
 pkgs/development/libraries/qt-5/qtModule.nix            | 1 -
 pkgs/development/tools/kustomize/4.nix                  | 1 -
 pkgs/development/tools/kustomize/default.nix            | 1 -
 10 files changed, 3 insertions(+), 17 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 84aee5448b7c..498948cbaf16 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20248,12 +20248,6 @@
     github = "peret";
     githubId = 617977;
   };
-  periklis = {
-    email = "theopompos@gmail.com";
-    github = "periklis";
-    githubId = 152312;
-    name = "Periklis Tsirakidis";
-  };
   perstark = {
     email = "perstark.se@gmail.com";
     github = "perstarkse";
diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 06bb07268c07..de4af566532a 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -69,7 +69,6 @@ let
         maintainers = with lib.maintainers; [
           offline
           vdemeester
-          periklis
           teutat3s
         ];
       };
diff --git a/pkgs/by-name/lg/lguf-brightness/package.nix b/pkgs/by-name/lg/lguf-brightness/package.nix
index 2b367ae3f331..1dcdcf634172 100644
--- a/pkgs/by-name/lg/lguf-brightness/package.nix
+++ b/pkgs/by-name/lg/lguf-brightness/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
     description = "Adjust brightness for LG UltraFine 4K display (cross platform)";
     homepage = "https://github.com/periklis/lguf-brightness";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ periklis ];
+    maintainers = [ ];
     mainProgram = "lguf_brightness";
     platforms = with lib.platforms; linux ++ darwin;
   };
diff --git a/pkgs/by-name/sk/skhd/package.nix b/pkgs/by-name/sk/skhd/package.nix
index ba6762548460..4c2012220a51 100644
--- a/pkgs/by-name/sk/skhd/package.nix
+++ b/pkgs/by-name/sk/skhd/package.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       cmacrae
       lnl7
-      periklis
       khaneliman
     ];
     platforms = lib.platforms.darwin;
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 654212dc45fe..020e9e9580e5 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -549,7 +549,6 @@ stdenv.mkDerivation (
         maintainers = with lib.maintainers; [
           qknight
           ttuegel
-          periklis
           bkchr
         ];
         pkgConfigModules = [
diff --git a/pkgs/development/libraries/qt-5/modules/qtmacextras.nix b/pkgs/development/libraries/qt-5/modules/qtmacextras.nix
index 409e80b395b7..38fc7d0caae1 100644
--- a/pkgs/development/libraries/qt-5/modules/qtmacextras.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtmacextras.nix
@@ -8,7 +8,7 @@ qtModule {
   pname = "qtmacextras";
   propagatedBuildInputs = [ qtbase ];
   meta = {
-    maintainers = with lib.maintainers; [ periklis ];
+    maintainers = [ ];
     platforms = lib.platforms.darwin;
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
index bba5e4f393db..bf4282fffef0 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
@@ -108,9 +108,7 @@ qtModule {
   enableParallelBuilding = true;
 
   meta = {
-    maintainers = with lib.maintainers; [
-      periklis
-    ];
+    maintainers = [ ];
     knownVulnerabilities = [
       "QtWebkit upstream is unmaintained and receives no security updates, see https://blogs.gnome.org/mcatanzaro/2022/11/04/stop-using-qtwebkit/"
     ];
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index fa21bb05c864..04daeb222aef 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -114,7 +114,6 @@ mkDerivation (
       maintainers = with maintainers; [
         qknight
         ttuegel
-        periklis
         bkchr
       ];
       platforms = platforms.unix;
diff --git a/pkgs/development/tools/kustomize/4.nix b/pkgs/development/tools/kustomize/4.nix
index 82b511ecf65f..23b405bd9863 100644
--- a/pkgs/development/tools/kustomize/4.nix
+++ b/pkgs/development/tools/kustomize/4.nix
@@ -56,7 +56,6 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       carlosdagos
       vdemeester
-      periklis
       zaninime
       Chili-Man
       saschagrunert
diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 8aef962affae..3867f78ad12d 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -64,7 +64,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       carlosdagos
       vdemeester
-      periklis
       zaninime
       Chili-Man
       saschagrunert
