From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lambdock: 0.6.7 -> 0.7.5
Date: Thu, 22 Oct 2026 13:46:39 +0000
Message-ID: <577392.patch.4179caf6f91e@nixpkgs.nixlore.dev>
In-Reply-To: <577392@nixpkgs.nixlore.dev>
References: <577392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577392/commits/4179caf6f91e88af9d1c5bf629812dcb7449a3b6
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new release adds pure-Scheme and expanded C test suites and fixes an
out-of-bounds read when scoping short CSS selectors.

The tests now resolve icons through the GTK icon theme, so run them with
hicolor and adwaita in XDG_DATA_DIRS instead of aborting on the missing
theme.
---
 pkgs/by-name/la/lambdock/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lambdock/package.nix b/pkgs/by-name/la/lambdock/package.nix
index 4081dfd58f4a..d214e2e38f91 100644
--- a/pkgs/by-name/la/lambdock/package.nix
+++ b/pkgs/by-name/la/lambdock/package.nix
@@ -11,6 +11,8 @@
   xvfb-run,
   dbus,
   fontconfig,
+  hicolor-icon-theme,
+  adwaita-icon-theme,
   gtk4,
   gtk4-layer-shell,
   guile,
@@ -21,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lambdock";
-  version = "0.6.7";
+  version = "0.7.5";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -30,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jjba23";
     repo = "lambdock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0Ca2twkV6lKdqlw5jp8/bzE5lBoGhR8zaECRRg2wWrY=";
+    hash = "sha256-C+t8rbv/2sfAyO0cLWi+ydWBNZhilFPERkZhwoe0mUo=";
   };
 
   nativeBuildInputs = [
@@ -57,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
     dbus
     fontconfig
+    hicolor-icon-theme
+    adwaita-icon-theme
   ];
 
   checkPhase = ''
@@ -66,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     export HOME=$TMPDIR
     export XDG_RUNTIME_DIR=$TMPDIR
     export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
+    export XDG_DATA_DIRS=${hicolor-icon-theme}/share:${adwaita-icon-theme}/share
 
     # Disable accessibility bus queries and force GTK to use X11 under Xvfb
     export GTK_A11Y=none
