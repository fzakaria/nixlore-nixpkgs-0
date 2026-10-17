From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] c-blosc2: 2.23.1 -> 3.3.5
Date: Sat, 17 Oct 2026 10:58:04 +0000
Message-ID: <575212.patch.66638a768717@nixpkgs.nixlore.dev>
In-Reply-To: <575212@nixpkgs.nixlore.dev>
References: <575212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575212/commits/66638a768717aba938501fffdc749a0ce2481d54
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-blosc2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index 70671f1509ac..7bb2bc19017e 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -8,19 +8,20 @@
   static ? stdenv.hostPlatform.isStatic,
 
   lz4,
+  zfp,
   zlib-ng,
   zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-blosc2";
-  version = "2.23.1";
+  version = "3.3.5";
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "c-blosc2";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-iyEB1Hnvo42tMHyB4pDfXru5doFwNiFuxq21Tr3zLIg=";
+    sha256 = "sha256-X/LR88pHbCk0TPu0oGPsg9phXmwnHlXCxdxd+Wa69UY=";
   };
 
   # https://github.com/NixOS/nixpkgs/issues/144170
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     lz4
+    zfp
     zlib-ng
     zstd
   ];
@@ -43,9 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_STATIC=${if static then "ON" else "OFF"}"
     "-DBUILD_SHARED=${if static then "OFF" else "ON"}"
 
-    "-DPREFER_EXTERNAL_LZ4=ON"
-    "-DPREFER_EXTERNAL_ZLIB=ON"
-    "-DPREFER_EXTERNAL_ZSTD=ON"
+    "-DBLOSC_DEPENDENCY_MODE=EXTERNAL"
 
     "-DBUILD_EXAMPLES=OFF"
     "-DBUILD_BENCHMARKS=OFF"
