From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kulala-fmt: 3.1.0 -> 4.3.4
Date: Mon, 29 Jun 2026 19:46:06 +0000
Message-ID: <536774.patch.e38ad5489b84@nixpkgs.nixlore.dev>
In-Reply-To: <536774@nixpkgs.nixlore.dev>
References: <536774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536774/commits/e38ad5489b84e5a86229f0d8ca5734b234999553
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch dependency vendoring to pnpm for the current lockfile.

Changelog:
https://github.com/mistweaverco/kulala-fmt/compare/v3.1.0...v4.3.4
---
 pkgs/by-name/ku/kulala-fmt/package.nix | 64 ++++++--------------------
 1 file changed, 13 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
index b1b29d22a2df..4570d23a8c73 100644
--- a/pkgs/by-name/ku/kulala-fmt/package.nix
+++ b/pkgs/by-name/ku/kulala-fmt/package.nix
@@ -1,17 +1,18 @@
 {
   lib,
   stdenv,
-  bun,
   fetchFromGitHub,
+  fetchPnpmDeps,
   kulala-core,
   makeBinaryWrapper,
   nodejs,
-  writableTmpDirAsHomeHook,
+  pnpm_11,
+  pnpmConfigHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kulala-fmt";
-  version = "3.1.0";
+  version = "4.3.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,66 +21,27 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "mistweaverco";
     repo = "kulala-fmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4rVsw3dyoKrC6lj8m2R42iZmBk5G2LIVtV6Ro9pHSBo=";
+    hash = "sha256-sARZDtrF8JihVuE2Ix/f4h/OWIbdGW48xpVJlVmTdYY=";
   };
 
-  node_modules = stdenv.mkDerivation {
-    pname = "${finalAttrs.pname}-node_modules";
-    inherit (finalAttrs) version src;
-
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    nativeBuildInputs = [
-      bun
-      writableTmpDirAsHomeHook
-    ];
-
-    dontConfigure = true;
-
-    buildPhase = ''
-      runHook preBuild
-
-      bun install \
-        --cpu="*" \
-        --frozen-lockfile \
-        --ignore-scripts \
-        --no-progress \
-        --os="*"
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      cp -R node_modules $out/
-
-      runHook postInstall
-    '';
-
-    dontFixup = true;
-
-    outputHash = "sha256-z+jQC2RCav3VG/agWizcWFat8KgkGdBzaGQriviEbyo=";
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-wPMWFYRd3R570oAMORHTKamE0qcmIT+LFRuTiXFX97M=";
   };
 
   nativeBuildInputs = [
-    bun
     makeBinaryWrapper
     nodejs
+    pnpm_11
+    pnpmConfigHook
   ];
 
-  dontConfigure = true;
-
   buildPhase = ''
     runHook preBuild
 
-    cp -R ${finalAttrs.node_modules}/node_modules .
-    patchShebangs node_modules
-    bun run build
+    pnpm run build
 
     runHook postBuild
   '';
