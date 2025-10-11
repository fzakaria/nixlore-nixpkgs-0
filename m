From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bsc: 3.3.6 -> 3.3.12
Date: Sat, 11 Oct 2025 17:24:42 +0000
Message-ID: <451066.patch.a418816bb763@nixpkgs.nixlore.dev>
In-Reply-To: <451066@nixpkgs.nixlore.dev>
References: <451066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451066/commits/a418816bb763715fc59f1c99aefd703819d3cabd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsc/package.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bs/bsc/package.nix b/pkgs/by-name/bs/bsc/package.nix
index e9993023f300..a8c8688ea5f0 100644
--- a/pkgs/by-name/bs/bsc/package.nix
+++ b/pkgs/by-name/bs/bsc/package.nix
@@ -3,38 +3,34 @@
   stdenv,
   fetchFromGitHub,
   llvmPackages,
+  cmake,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bsc";
-  version = "3.3.6";
+  version = "3.3.12";
 
   src = fetchFromGitHub {
     owner = "IlyaGrebnov";
     repo = "libbsc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iUFKTDSAg2/57TPvR0nlmfVN2Z6O9kZKIg+BQQKvr/o=";
+    hash = "sha256-3dFwmThnDzbXB6m/rDfbSz4DZAlIsm4gUOT7YwexpKA=";
   };
 
   enableParallelBuilding = true;
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
+  nativeBuildInputs = [ cmake ];
 
-  postPatch = lib.optional (!stdenv.hostPlatform.isx86) ''
-    substituteInPlace makefile \
-      --replace-fail "-mavx2" ""
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
 
-    substituteInPlace makefile.cuda \
-      --replace-fail "-mavx2" ""
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "check_c_compiler_flag(-march=native COMPILER_SUPPORTS_MARCH_NATIVE_C)" "" \
+      --replace-fail "check_cxx_compiler_flag(-march=native COMPILER_SUPPORTS_MARCH_NATIVE_CXX)" ""
   '';
 
-  makeFlags = [
-    "CC=$(CXX)"
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  passthru.updateScript = nix-update-script {};
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "High performance block-sorting data compression library";
