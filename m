From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cc-switch-cli: fix build with system zstd and sqlite
Date: Fri, 13 Nov 2026 14:39:17 +0000
Message-ID: <587711.patch.b7d88fc00d9a@nixpkgs.nixlore.dev>
In-Reply-To: <587711@nixpkgs.nixlore.dev>
References: <587711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587711/commits/b7d88fc00d9a7b74445451a378cc789e9f7edeec
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: zstd-sys and libsqlite3-sys need system libraries since #537108 made cargoSetupHook force them (rusqlite no longer builds its bundled copy), and the package provided neither.

Fix: add zstd and sqlite to buildInputs and pkg-config to nativeBuildInputs; drop the comment claiming that SQLite is bundled.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index 753974b257c0..384b0fb3a8eb 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -7,6 +7,9 @@
   installShellFiles,
   writableTmpDirAsHomeHook,
   lsof,
+  pkg-config,
+  sqlite,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,7 +27,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-VEpDWh8fHG+889IMVFmq2d+6TGStbqdJolD2cpfkjxc=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd cc-switch \
       --bash <($out/bin/cc-switch completions bash) \
@@ -35,9 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  # rusqlite uses the "bundled" feature which compiles SQLite from source,
-  # so no system sqlite dependency is needed.
-
   nativeCheckInputs = [
     writableTmpDirAsHomeHook # needs $HOME for many tests
     lsof # used in some tests
