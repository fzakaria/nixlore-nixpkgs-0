From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch: 2.69.0 -> 2.70.0
Date: Wed, 14 Oct 2026 19:23:26 +0000
Message-ID: <574114.patch.1056df5cbff0@nixpkgs.nixlore.dev>
In-Reply-To: <574114@nixpkgs.nixlore.dev>
References: <574114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574114/commits/1056df5cbff07b751fbc8ccb564892bf210d9d6e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add darwin.sigtool for upstream's new codesign steps. Disable Darwin
stripping to preserve the com.apple.* signing identifiers required for
now-playing access.
---
 pkgs/by-name/fa/fastfetch-unwrapped/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
index 5fb9c33ab6da..ad38d62a5c99 100644
--- a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
+++ b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
@@ -5,6 +5,7 @@
   apple-sdk_15,
   chafa,
   cmake,
+  darwin,
   dbus,
   dconf,
   ddcutil,
@@ -47,7 +48,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastfetch-unwrapped";
-  version = "2.69.0";
+  version = "2.70.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -56,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fastfetch-cli";
     repo = "fastfetch";
     tag = finalAttrs.version;
-    hash = "sha256-osfQZEP6t3TdwlO+0agD8fU2z1UECJWLF+WPovwEk64=";
+    hash = "sha256-WbgB9dvh+Iqyf1Ys6X/XH3YzKgLYTmaCp04LYOuFAhE=";
   };
 
   outputs = [
@@ -68,6 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool
   ];
 
   buildInputs = [
@@ -143,6 +147,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  # Stripping replaces the signing identifiers needed for macOS now-playing access.
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
   passthru = {
     updateScript = nix-update-script { };
   };
