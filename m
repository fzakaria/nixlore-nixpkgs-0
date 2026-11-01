From: =?utf-8?q?J=C3=A9r=C3=B4me_Prudent?= <jprudent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omnidiff: 0.3.0 -> 0.5.0
Date: Sun, 01 Nov 2026 20:35:57 +0000
Message-ID: <581923.patch.3ddc5400d467@nixpkgs.nixlore.dev>
In-Reply-To: <581923@nixpkgs.nixlore.dev>
References: <581923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581923/commits/3ddc5400d46788e8a7c4e41f5ad0b4d6c81eb54d
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pkg-config and oniguruma: rustPlatform sets
RUSTONIG_SYSTEM_LIBONIG=1, and syntect enables the onig backend, so
onig_sys otherwise fails to find the system library.
---
 pkgs/by-name/om/omnidiff/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omnidiff/package.nix b/pkgs/by-name/om/omnidiff/package.nix
index 9a1e46301033..3aa56efdaa6c 100644
--- a/pkgs/by-name/om/omnidiff/package.nix
+++ b/pkgs/by-name/om/omnidiff/package.nix
@@ -4,12 +4,14 @@
   installShellFiles,
   lib,
   nix-update-script,
+  oniguruma,
+  pkg-config,
   rustPlatform,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "omnidiff";
-  version = "0.3.0";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
@@ -17,12 +19,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ivankovic";
     repo = "omnidiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UKVsTsWot1EJWU0k2atnomcPDlUEbJl2xk03K+SfNeI=";
+    hash = "sha256-6hJwBCZa7rJNpLmh/RjpasoSvX7XzzSdk5oRU1c9Zio=";
   };
 
-  cargoHash = "sha256-XUZPUVamZ/edJueCELqW2+j0Mh4fXUST/VIN2y/17mo=";
+  cargoHash = "sha256-Ea6cHAlPOGJKNp49fqKYZPHEo/1HiA+/HwevqGHYBl4=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ oniguruma ];
 
   nativeCheckInputs = [ git ];
 
