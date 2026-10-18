From: "jk" <47693+sectore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bend2: 2.0.5 -> 2.0.37
Date: Sun, 18 Oct 2026 18:59:01 +0000
Message-ID: <575709.patch.26c74387e51e@nixpkgs.nixlore.dev>
In-Reply-To: <575709@nixpkgs.nixlore.dev>
References: <575709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575709/commits/26c74387e51e594d36591d85c89cc5453b1b2873
X-GitHub-Login: sectore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bend2/package.nix | 31 ++++++++++++-------------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/be/bend2/package.nix b/pkgs/by-name/be/bend2/package.nix
index e9c69c50459a..4e943dca35aa 100644
--- a/pkgs/by-name/be/bend2/package.nix
+++ b/pkgs/by-name/be/bend2/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   stdenvNoCC,
-  fetchurl,
+  fetchFromGitHub,
   bun,
   llvmPackages,
-  makeWrapper,
+  makeBinaryWrapper,
   symlinkJoin,
   versionCheckHook,
   config,
@@ -12,10 +12,7 @@
   cudaPackages,
   addDriverRunpath,
   apple-sdk_15,
-  writeShellScript,
-  curl,
-  jq,
-  nix-update,
+  nix-update-script,
 }:
 
 let
@@ -32,19 +29,19 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bend2";
-  version = "2.0.5";
+  version = "2.0.37";
 
-  src = fetchurl {
-    url = "https://bend-lang.com/dl/${finalAttrs.version}.tar.gz";
-    hash = "sha256-TbcOd84bECfx0OFd7gJZIfp5SptBWt1DUOx8ZKzyd1s=";
+  src = fetchFromGitHub {
+    owner = "bendlang";
+    repo = "bend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BtOznD2a757sWIqHU57fRJdjEGDOcYnwHO3dp9YxBIY=";
   };
 
-  sourceRoot = ".";
-
   __structuredAttrs = true;
   strictDeps = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   dontBuild = true;
 
@@ -90,16 +87,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  # upstream tags no releases; its manifest names the latest one
-  passthru.updateScript = writeShellScript "update-bend2" ''
-    set -euo pipefail
-    version=$(${lib.getExe curl} -fsSL https://bend-lang.com/dl/latest.json | ${lib.getExe jq} -r .ver)
-    ${lib.getExe nix-update} bend2 --version "$version"
-  '';
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Dependently typed, affine language that verifies proofs and runs on CPU threads and GPUs";
     homepage = "https://bend-lang.com";
+    changelog = "https://github.com/bendlang/bend/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "bend";
     maintainers = with lib.maintainers; [ reu ];
