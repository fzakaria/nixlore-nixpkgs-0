From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] llvmPackages.libunwind: build ARM64X on ARM64EC
Date: Wed, 09 Dec 2026 18:25:00 +0000
Message-ID: <599956.patch.934447c05856@nixpkgs.nixlore.dev>
In-Reply-To: <599956@nixpkgs.nixlore.dev>
References: <599956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599956/commits/934447c058568fcef3df6a987183e8dbfa8b6bef
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/common/libunwind/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 85213c55a14b..e79f6e148a40 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -63,6 +63,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LIBUNWIND_ENABLE_SHARED" enableShared)
     (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libunwind")
   ]
+  # Build ARM64EC as ARM64X to support applications that want to build for ARM64X. This is supported only by Clang 23+.
+  ++ lib.optionals (stdenv.hostPlatform.isWindows && stdenv.hostPlatform.isEC) [
+    (lib.cmakeFeature "CMAKE_ASM_FLAGS_INIT" "-marm64x")
+    (lib.cmakeFeature "CMAKE_C_FLAGS_INIT" "-marm64x")
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS_INIT" "-marm64x")
+  ]
   ++ devExtraCmakeFlags;
 
   postInstall =
