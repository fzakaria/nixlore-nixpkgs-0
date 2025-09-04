From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] draco: minimize inputs
Date: Thu, 04 Sep 2025 06:54:38 +0000
Message-ID: <440070.patch.d08104f5730a@nixpkgs.nixlore.dev>
In-Reply-To: <440070@nixpkgs.nixlore.dev>
References: <440070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440070/commits/d08104f5730af2f75e6dd72d34c3d1882071d932
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/draco/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dr/draco/package.nix b/pkgs/by-name/dr/draco/package.nix
index e2f5ff3c4dcb..06d9cc5f4223 100644
--- a/pkgs/by-name/dr/draco/package.nix
+++ b/pkgs/by-name/dr/draco/package.nix
@@ -24,12 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "draco";
     rev = finalAttrs.version;
-    hash = "sha256-p0Mn4kGeBBKL7Hoz4IBgb6Go6MdkgE7WZgxAnt1tE/0=";
-    fetchSubmodules = true;
+    hash = "sha256-Y1bwBFe3bCklZN2+TBs6mhqDKQjrezMiT5zXlPFuMew=";
   };
 
   # ld: unknown option: --start-group
-  postPatch = ''
+  postPatch = lib.optional stdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/draco_targets.cmake \
       --replace-fail "^Clang" "^AppleClang"
   '';
@@ -37,12 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     python3
+    gtest
   ];
 
-  buildInputs = [
-    gtest
-  ]
-  ++ lib.optionals withTranscoder [
+  buildInputs = lib.optionals withTranscoder [
     eigen
     ghc_filesystem
     tinygltf
