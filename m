From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flatpak-builder: 1.4.10 -> 1.4.12
Date: Mon, 09 Nov 2026 06:01:31 +0000
Message-ID: <585274.patch.2f1d12bf67b5@nixpkgs.nixlore.dev>
In-Reply-To: <585274@nixpkgs.nixlore.dev>
References: <585274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585274/commits/2f1d12bf67b5ba7e222e17650de6afa36b2332f9
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/fl/flatpak-builder/fix-paths.patch | 8 ++++++--
 pkgs/by-name/fl/flatpak-builder/package.nix     | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak-builder/fix-paths.patch b/pkgs/by-name/fl/flatpak-builder/fix-paths.patch
index b2ffbf91094a..68240760e2eb 100644
--- a/pkgs/by-name/fl/flatpak-builder/fix-paths.patch
+++ b/pkgs/by-name/fl/flatpak-builder/fix-paths.patch
@@ -99,17 +99,21 @@ diff --git a/src/builder-source-patch.c b/src/builder-source-patch.c
 index 8721e1e4..d7f4d840 100644
 --- a/src/builder-source-patch.c
 +++ b/src/builder-source-patch.c
-@@ -250,16 +250,16 @@ patch (GFile      *dir,
- 
+@@ -269,20 +269,20 @@ patch (GFile      *dir,
+
    args = g_ptr_array_new ();
    if (use_git) {
 -    g_ptr_array_add (args, "git");
 +    g_ptr_array_add (args, "@git@");
+     g_ptr_array_add (args, "-c");
+     g_ptr_array_add (args, "core.hooksPath=/dev/null");
      g_ptr_array_add (args, "apply");
      g_ptr_array_add (args, "-v");
    } else if (use_git_am) {
 -    g_ptr_array_add (args, "git");
 +    g_ptr_array_add (args, "@git@");
+     g_ptr_array_add (args, "-c");
+     g_ptr_array_add (args, "core.hooksPath=/dev/null");
      g_ptr_array_add (args, "am");
      g_ptr_array_add (args, "--keep-cr");
      g_ptr_array_add (args, "--no-gpg-sign");
diff --git a/pkgs/by-name/fl/flatpak-builder/package.nix b/pkgs/by-name/fl/flatpak-builder/package.nix
index 97c69d818e29..eeb6272b642f 100644
--- a/pkgs/by-name/fl/flatpak-builder/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder/package.nix
@@ -43,6 +43,7 @@
   patch,
   rpm,
   attr,
+  versionCheckHook,
 }:
 
 let
@@ -52,7 +53,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak-builder";
-  version = "1.4.10";
+  version = "1.4.12";
 
   outputs = [
     "out"
@@ -64,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   # fetchFromGitHub fetches an archive which does not contain the full source (https://github.com/flatpak/flatpak-builder/issues/558)
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak-builder/releases/download/${finalAttrs.version}/flatpak-builder-${finalAttrs.version}.tar.xz";
-    hash = "sha256-sXIQeMBpfIyh19uWUjK1CdGqh/aLTa43jrUAvd3bnME=";
+    hash = "sha256-jVt5H3qESdao68/wyNar1TNRE/VnA79Xd+5MfbS9o3g=";
   };
 
   patches = [
@@ -144,6 +145,9 @@ stdenv.mkDerivation (finalAttrs: {
       wrapProgram $out/bin/flatpak-builder --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufLoadersCache}
     '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     installedTestsDependencies = [
       gnupg
