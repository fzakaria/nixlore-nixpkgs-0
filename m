From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] llvmPackages.libcxx: build ARM64X on ARM64EC
Date: Wed, 09 Dec 2026 18:24:59 +0000
Message-ID: <599956.patch.4bab2b74d5f0@nixpkgs.nixlore.dev>
In-Reply-To: <599956@nixpkgs.nixlore.dev>
References: <599956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599956/commits/4bab2b74d5f0df0b75be696a826508c9a371af0a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/libcxx/default.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 0273026d0e81..000c5ff168a1 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -100,6 +100,17 @@ let
     (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
     (lib.cmakeBool "UNIX" true) # Required otherwise libc++ fails to detect the correct linker
   ]
+  # Build ARM64EC as ARM64X to support applications that want to build for ARM64X. This is supported only by Clang 23+.
+  ++
+    lib.optionals
+      (
+        stdenv.hostPlatform.isWindows && stdenv.hostPlatform.isEC && lib.versionAtLeast release_version "23"
+      )
+      [
+        (lib.cmakeFeature "CMAKE_ASM_FLAGS_INIT" "-marm64x")
+        (lib.cmakeFeature "CMAKE_C_FLAGS_INIT" "-marm64x")
+        (lib.cmakeFeature "CMAKE_CXX_FLAGS_INIT" "-marm64x")
+      ]
   ++ cxxCMakeFlags
   ++ lib.optionals (cxxabi == null) cxxabiCMakeFlags
   ++ devExtraCmakeFlags;
