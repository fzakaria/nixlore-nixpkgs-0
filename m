From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lcevcdec: 3.3.8 -> 4.0.1
Date: Sat, 06 Sep 2025 15:03:17 +0000
Message-ID: <440686.patch.a486739e7465@nixpkgs.nixlore.dev>
In-Reply-To: <440686@nixpkgs.nixlore.dev>
References: <440686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440686/commits/a486739e74654ff7cca0408fa3d5531f97cd865c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcevcdec/package.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index 6ca495b21718..29c6acb14aae 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lcevcdec";
-  version = "3.3.8";
+  version = "4.0.1";
 
   outputs = [
     "out"
@@ -26,16 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "v-novaltd";
     repo = "LCEVCdec";
     tag = finalAttrs.version;
-    hash = "sha256-s7gY3l5ML+7T7i6DsstC75XXgxQgTWyITfa+8OhHl+w=";
+    hash = "sha256-azY4xle2wwopT9qEHa4+nXPkGzscWz9tYof1qN7Nw8c=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/010-lcevcdec-fix-pkgconfig-libs.patch?h=lcevcdec&id=a3470fad7d64dfc9d5ebd7ed0c09cb1fb5e2488f";
-      hash = "sha256-z65W3k2OA/QDX0jJu4nmXtpi8kTcUFN7cK82PsI4jrQ=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace cmake/tools/version_files.py \
       --replace-fail "args.git_version" '"${finalAttrs.version}"' \
@@ -43,20 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "args.git_date" '"1970-01-01"'
     substituteInPlace cmake/templates/lcevc_dec.pc.in \
       --replace-fail "@GIT_SHORT_VERSION@" "${finalAttrs.version}"
-
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.avxSupport) ''
-    substituteInPlace cmake/modules/Compiler/GNU.cmake \
-      --replace-fail "-mavx" ""
-
-     substituteInPlace src/core/decoder/src/common/simd.c \
-      --replace-fail "((_xgetbv(kControlRegister) & kOSXSaveMask) == kOSXSaveMask)" "false"
   '';
 
   env = {
     includedir = "${placeholder "dev"}/include";
     libdir = "${placeholder "out"}/lib";
-    NIX_CFLAGS_COMPILE = "-Wno-error=unused-variable";
   };
 
   nativeBuildInputs = [
@@ -78,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "VN_CORE_AVX2" stdenv.hostPlatform.avx2Support)
     # Requires avx for checking on runtime
     (lib.cmakeBool "VN_CORE_SSE" stdenv.hostPlatform.avxSupport)
+    (lib.cmakeBool "VN_SDK_SIMD" stdenv.hostPlatform.avxSupport)
   ];
 
   passthru = {
