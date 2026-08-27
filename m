From: "vodkya" <vodkya@vodkya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tpsecore: use writableTmpDirAsHomeHook
Date: Thu, 27 Aug 2026 21:57:07 +0000
Message-ID: <557179.patch.6bc192f2998c@nixpkgs.nixlore.dev>
In-Reply-To: <557179@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179/commits/6bc192f2998c64b83fef34a5f640dd9b6e679d9f
X-GitHub-Login: vodkya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/tp/tpsecore/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tpsecore/package.nix b/pkgs/by-name/tp/tpsecore/package.nix
index 06db8afbef43..2ff5b3a7d9dc 100644
--- a/pkgs/by-name/tp/tpsecore/package.nix
+++ b/pkgs/by-name/tp/tpsecore/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   rustPlatform,
   rustc,
+  writableTmpDirAsHomeHook,
   binaryen,
 }:
 
@@ -22,13 +23,14 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [
     binaryen
     rustc.llvmPackages.lld
+    writableTmpDirAsHomeHook
   ];
 
   buildPhase = ''
     runHook preBuild
 
-    HOME=$(mktemp -d) cargo build --profile release \
-    --target wasm32-unknown-unknown --features wasm_rendering
+    cargo build --profile release \
+      --target wasm32-unknown-unknown --features wasm_rendering
 
     runHook postBuild
   '';
