From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.lancedb: 0.36.0 -> 0.37.1
Date: Sat, 22 Aug 2026 02:05:10 +0000
Message-ID: <555274.patch.7cd6fa1480ce@nixpkgs.nixlore.dev>
In-Reply-To: <555274@nixpkgs.nixlore.dev>
References: <555274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555274/commits/7cd6fa1480ce75c30312d21d0604e75bc59a587d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lancedb/lancedb/compare/v0.36.0...v0.37.1

Changelog: https://github.com/lancedb/lancedb/releases/tag/v0.37.1
---
 .../python-modules/lancedb/default.nix          | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index 096766b79646..f569c55eb361 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -42,22 +42,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lancedb";
-  version = "0.36.0";
+  version = "0.37.1";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lancedb";
     repo = "lancedb";
-    tag = "python-v${finalAttrs.version}";
-    hash = "sha256-JOUrLHoVBZs4B8UGYFZIs00kzBnxFFAkTXFIz2bOZ7w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ibyiZeZDSI7W7Cog+6N5zp7jr2Rm0Ql0BfePngucPW0=";
   };
 
   buildAndTestSubdir = "python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-KEczUf/e3+Eb53pouOzajp+yVjWctDUNbdVEgQVoCZE=";
+    hash = "sha256-aBc77iHWrFJhygwtcZaIu6ScHNnDXxn+QKHmvjRYLWg=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
@@ -68,7 +68,7 @@ buildPythonPackage (finalAttrs: {
   # dependencies), so they are never codegen'd and runtime dispatch falls back to the equivalent
   # AVX2 / scalar kernels.
   postPatch = ''
-    lanceDistance="$cargoDepsCopy/source-registry-0/lance-linalg-9.0.0/src/distance"
+    lanceDistance=("$cargoDepsCopy"/source-registry-0/lance-linalg-*/src/distance)
 
     substituteInPlace "$lanceDistance/dot_u8.rs" \
       --replace-fail "return |a, b| unsafe { x86::dot_u8_avx512_vnni(a, b) };" ""
@@ -169,12 +169,7 @@ buildPythonPackage (finalAttrs: {
     "test_remote_db.py"
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "python-v(.*)"
-    ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Developer-friendly, serverless vector database for AI applications";
