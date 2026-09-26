From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mlxbf-bootctl: modernize
Date: Sat, 26 Sep 2026 23:00:29 +0000
Message-ID: <567268.patch.ffd546323a80@nixpkgs.nixlore.dev>
In-Reply-To: <567268@nixpkgs.nixlore.dev>
References: <567268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567268/commits/ffd546323a806dd5aa8a3cec61a253eb34b8c7c4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlxbf-bootctl/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ml/mlxbf-bootctl/package.nix b/pkgs/by-name/ml/mlxbf-bootctl/package.nix
index c7e2321be2ea..dd9e4fe57e46 100644
--- a/pkgs/by-name/ml/mlxbf-bootctl/package.nix
+++ b/pkgs/by-name/ml/mlxbf-bootctl/package.nix
@@ -3,10 +3,15 @@
   fetchFromGitHub,
   lib,
 }:
-
-stdenv.mkDerivation rec {
+let
+  stableVersion = "1.1.6";
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "mlxbf-bootctl";
-  version = "1.1-6-unstable-2025-01-16";
+  version = "${stableVersion}-unstable-2025-01-16";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mellanox";
@@ -16,14 +21,16 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
+    runHook preInstall
     install -D mlxbf-bootctl $out/bin/mlxbf-bootctl
+    runHook postInstall
   '';
 
   meta = {
     description = "Control BlueField boot partitions";
     homepage = "https://github.com/Mellanox/mlxbf-bootctl";
     license = lib.licenses.bsd2;
-    changelog = "https://github.com/Mellanox/mlxbf-bootctl/releases/tag/${pname}-${version}";
+    changelog = "https://github.com/Mellanox/mlxbf-bootctl/releases/tag/${finalAttrs.pname}-${stableVersion}";
     # This package is supposed to only run on a BlueField. Thus aarch64-linux
     # is the only relevant platform.
     platforms = [ "aarch64-linux" ];
@@ -32,4 +39,4 @@ stdenv.mkDerivation rec {
       thillux
     ];
   };
-}
+})
