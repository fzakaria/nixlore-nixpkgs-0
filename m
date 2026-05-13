From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlcompressor: 0.4.0 -> 0.5.0
Date: Wed, 13 May 2026 14:21:44 +0000
Message-ID: <519804.patch.f7d81cede900@nixpkgs.nixlore.dev>
In-Reply-To: <519804@nixpkgs.nixlore.dev>
References: <519804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519804/commits/f7d81cede9004757910cc44d2e78267d490cf77c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlcompressor/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index a7fff69c4ddd..9417c80aeb1a 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -8,6 +8,7 @@
   darwin,
   ninja,
   pkg-config,
+  python3,
   writableTmpDirAsHomeHook,
 
   # buildInputs
@@ -29,13 +30,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "zlcompressor";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "ZL-Audio";
     repo = "ZLCompressor";
     tag = finalAttrs.version;
-    hash = "sha256-u+2cfCNjMUXo+7/qBUU4BdDQcUyeQfd9kvARi3AAK48=";
+    hash = "sha256-vSGadtUm6AEWEaNr3gCybEtc7NY3s3SQi8UVXoRsKCA=";
     fetchSubmodules = true;
   };
 
@@ -43,6 +44,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
+    python3
     writableTmpDirAsHomeHook
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isDarwin [ darwin.sigtool ];
@@ -93,6 +95,20 @@ clangStdenv.mkDerivation (finalAttrs: {
       if clangStdenv.hostPlatform.isAarch64 then "neon64" else "sse2;avx;avx2"
     ))
     (lib.cmakeBool "ZL_JUCE_COPY_PLUGIN" false)
+    # Highway is vendored as a submodule and built in single-target static
+    # dispatch mode (HWY_COMPILE_ONLY_STATIC), so exactly one SIMD target must
+    # be picked at build time. Accepted values: SSE2 / SSE4 / AVX2 / NEON.
+    #
+    # We pick SSE2 on x86_64 because that's the only SIMD extension guaranteed
+    # by nixpkgs' baseline x86_64-linux platform.
+    # Users who know their CPU supports more can opt in per-package:
+    #
+    #   zlcompressor.overrideAttrs (old: {
+    #     cmakeFlags = (old.cmakeFlags or []) ++ [ "-DZL_HWY_STATIC_TARGET=AVX2" ];
+    #   })
+    (lib.cmakeFeature "ZL_HWY_STATIC_TARGET" (
+      if clangStdenv.hostPlatform.isAarch64 then "NEON" else "SSE2"
+    ))
     # set the version for in the settings screen.
     (lib.cmakeFeature "FOOBAR_VERSION" "${finalAttrs.version}")
   ];
