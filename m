From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: fix vendored system deps, fix darwin build
Date: Tue, 06 Oct 2026 19:35:47 +0000
Message-ID: <570990.patch.755f9ba2d4a9@nixpkgs.nixlore.dev>
In-Reply-To: <570990@nixpkgs.nixlore.dev>
References: <570990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570990/commits/755f9ba2d4a94016537754d1cba01e66f0e23c3d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/de/delta/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 0fc1c769f4f9..26f313f5c080 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -6,10 +6,12 @@
   installShellFiles,
   pkg-config,
   oniguruma,
+  libgit2,
   stdenv,
   git,
   zlib,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -32,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     oniguruma
+    libgit2
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     zlib
@@ -41,6 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     RUSTONIG_SYSTEM_LIBONIG = true;
+    LIBGIT2_NO_VENDOR = 1;
   };
 
   postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
@@ -68,7 +72,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeInstallCheckInputs = [
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
+  versionCheckKeepEnvironment = [ "HOME" ];
   doInstallCheck = true;
 
   meta = {
