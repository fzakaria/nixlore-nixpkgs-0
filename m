From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vips: 8.16.1 -> 8.17.1
Date: Mon, 01 Sep 2025 18:54:05 +0000
Message-ID: <439291.patch.1aff52f4bcf2@nixpkgs.nixlore.dev>
In-Reply-To: <439291@nixpkgs.nixlore.dev>
References: <439291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439291/commits/1aff52f4bcf2f313519f389d0c24db3b61bb7293
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libvips/libvips/compare/refs/tags/v8.16.1...refs/tags/v8.17.1

Changelog: https://github.com/libvips/libvips/blob/refs/tags/v8.17.1/ChangeLog
(cherry picked from commit 66c345cf6f0cc89920674879008049a0af46d83e)
---
 pkgs/by-name/vi/vips/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 0a560aa19214..c0ea8a059fab 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -5,8 +5,8 @@
 
   # Native build inputs
   docbook-xsl-nons,
+  gi-docgen,
   gobject-introspection,
-  gtk-doc,
   meson,
   ninja,
   pkg-config,
@@ -52,7 +52,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vips";
-  version = "8.16.1";
+  version = "8.17.1";
 
   outputs = [
     "bin"
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libvips";
     repo = "libvips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F2ymfvqwuCtNtFIOLgXvqRWATSMaeV7EQKYyQalCNfc=";
+    hash = "sha256-Sc2BWdQIgL/dI0zfbEQVCs3+1QBrLE7BsE3uFHe9C/c=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -74,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  postPatch = ''
+    patchShebangs .
+  '';
+
   nativeBuildInputs = [
     docbook-xsl-nons
     gobject-introspection
@@ -82,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) [
-    gtk-doc
+    gi-docgen
   ];
 
   buildInputs = [
@@ -127,10 +131,14 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "introspection" withIntrospection)
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) (
-    lib.mesonBool "gtk_doc" true
+    lib.mesonBool "docs" true
   )
   ++ lib.optional (imagemagick == null) (lib.mesonEnable "magick" false);
 
+  postFixup = ''
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     tests = {
       pkg-config = testers.hasPkgConfigModules {
@@ -144,17 +152,17 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "v([0-9.]+)"
+        "^v([0-9.]+)$"
       ];
     };
   };
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/libvips/libvips/blob/${finalAttrs.src.rev}/ChangeLog";
     homepage = "https://www.libvips.org/";
     description = "Image processing system for large images";
-    license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [
       kovirobi
       anthonyroussel
     ];
@@ -162,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
       "vips"
       "vips-cpp"
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
     mainProgram = "vips";
   };
 })
