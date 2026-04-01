From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feedbackd: 0.8.5 -> 0.8.9
Date: Wed, 01 Apr 2026 22:41:57 +0000
Message-ID: <505842.patch.0790cda9c44d@nixpkgs.nixlore.dev>
In-Reply-To: <505842@nixpkgs.nixlore.dev>
References: <505842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505842/commits/0790cda9c44d09709f7802afe87c3b840e7825bf
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedbackd/package.nix | 29 ++++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fe/feedbackd/package.nix b/pkgs/by-name/fe/feedbackd/package.nix
index 4c69db645be7..c7f33858bd52 100644
--- a/pkgs/by-name/fe/feedbackd/package.nix
+++ b/pkgs/by-name/fe/feedbackd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  testers,
   docbook-xsl-nons,
   docutils,
   gi-docgen,
@@ -27,7 +28,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "feedbackd";
-  version = "0.8.5";
+  version = "0.8.9";
 
   outputs = [
     "out"
@@ -37,12 +38,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
-    owner = "agx";
+    owner = "feedbackd";
     repo = "feedbackd";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-m8jDn7gDrZOsdFl17IsIINgcpuHmmtNOCEEdQFwVj6g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4cbH5jzbLROs/FtbiktlyZPGPYiIo3wgqgOCzyzNzzs=";
   };
 
+  postPatch = ''
+    patchShebangs run.in
+
+    substituteInPlace data/72-feedbackd.rules \
+      --replace-fail '/usr/libexec/' "$out/libexec/"
+  '';
+
   depsBuildBuild = [
     pkg-config
   ];
@@ -73,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dgtk_doc=true"
     "-Dman=true"
+    "-Dmedia-roles=true"
     # Make compiling work when doCheck = false
     "-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
   ];
@@ -84,11 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  postInstall = ''
-    mkdir -p $out/lib/udev/rules.d
-    sed "s|/usr/libexec/|$out/libexec/|" < $src/data/90-feedbackd.rules > $out/lib/udev/rules.d/90-feedbackd.rules
-  '';
-
   postFixup = ''
     # Move developer documentation to devdoc output.
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
@@ -103,6 +107,10 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
     updateScript = nix-update-script { };
   };
 
@@ -110,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Theme based Haptic, Visual and Audio Feedback";
-    homepage = "https://gitlab.freedesktop.org/agx/feedbackd/";
+    homepage = "https://gitlab.freedesktop.org/feedbackd/feedbackd/";
     license = with lib.licenses; [
       # feedbackd
       gpl3Plus
@@ -122,6 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
       pacman99
       Luflosi
     ];
+    pkgConfigModules = [ "libfeedback-0.0" ];
     platforms = lib.platforms.linux;
   };
 })
