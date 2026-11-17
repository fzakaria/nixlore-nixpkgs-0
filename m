From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlpage: fix build with system libraries
Date: Tue, 17 Nov 2026 06:52:18 +0000
Message-ID: <589359.patch.fca714e7f659@nixpkgs.nixlore.dev>
In-Reply-To: <589359@nixpkgs.nixlore.dev>
References: <589359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589359/commits/fca714e7f659f044f2c2c54239c4bdb5e205f95e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sq/sqlpage/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
index cca9e0fd458e..6b8e980e7478 100644
--- a/pkgs/by-name/sq/sqlpage/package.nix
+++ b/pkgs/by-name/sq/sqlpage/package.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   fetchFromGitHub,
   fetchNpmDeps,
   lib,
@@ -30,6 +31,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-bp8+lP7cUAWf/4EieiwEryFbIBmO0AxXJvHfABruj6g=";
   };
 
+  # sqlx opens its shared in-memory database as "file:sqlx-in-memory-N" without
+  # SQLITE_OPEN_URI. The bundled SQLite is built with SQLITE_USE_URI and parses
+  # the URI anyway; the system SQLite doesn't, so every pooled connection gets
+  # its own empty database.
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/sqlx-core-oldapi-*/src/sqlite/connection/establish.rs \
+      --replace-fail 'flags |= SQLITE_OPEN_MEMORY;' 'flags |= SQLITE_OPEN_MEMORY | libsqlite3_sys::SQLITE_OPEN_URI;'
+  '';
+
   preBuild = ''
     npm run build
   '';
@@ -41,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     sqlite
     unixodbc
     zstd
@@ -48,6 +59,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
+  # Tests bind to and connect to localhost
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
