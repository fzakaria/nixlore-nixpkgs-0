From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shader-slang: use lib cmake helpers where possible
Date: Thu, 09 Oct 2025 14:05:06 +0000
Message-ID: <450298.patch.0929ec84051f@nixpkgs.nixlore.dev>
In-Reply-To: <450298@nixpkgs.nixlore.dev>
References: <450298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450298/commits/0929ec84051f52f2273a6d8f4252168a69e9bb55
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shader-slang/package.nix | 28 +++++++++++++-----------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index f66135fef376..5ae63d76d662 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -86,25 +86,27 @@ stdenv.mkDerivation (finalAttrs: {
     "-GNinja Multi-Config"
     # The cmake setup hook only specifies `-DCMAKE_BUILD_TYPE=Release`,
     # which does nothing for "Ninja Multi-Config".
-    "-DCMAKE_CONFIGURATION_TYPES=RelWithDebInfo"
+    (lib.cmakeFeature "CMAKE_CONFIGURATION_TYPES" "RelWithDebInfo")
     # Handled by separateDebugInfo so we don't need special installation handling
-    "-DSLANG_ENABLE_SPLIT_DEBUG_INFO=OFF"
-    "-DSLANG_VERSION_FULL=v${finalAttrs.version}-nixpkgs"
-    "-DSLANG_USE_SYSTEM_MINIZ=ON"
-    "-DSLANG_USE_SYSTEM_LZ4=ON"
+    (lib.cmakeBool "SLANG_ENABLE_SPLIT_DEBUG_INFO" false)
+    (lib.cmakeFeature "SLANG_VERSION_FULL" "v${finalAttrs.version}-nixpkgs")
+    (lib.cmakeBool "SLANG_USE_SYSTEM_MINIZ" true)
+    (lib.cmakeBool "SLANG_USE_SYSTEM_LZ4" true)
     (lib.cmakeBool "SLANG_USE_SYSTEM_UNORDERED_DENSE" true)
-    "-DSLANG_SLANG_LLVM_FLAVOR=DISABLE"
+    (lib.cmakeFeature "SLANG_SLANG_LLVM_FLAVOR" "DISABLE")
     # slang-rhi tries to download headers and precompiled binaries for these backends
-    "-DSLANG_RHI_ENABLE_OPTIX=OFF"
-    "-DSLANG_RHI_ENABLE_VULKAN=OFF"
-    "-DSLANG_RHI_ENABLE_METAL=OFF"
-    "-DSLANG_RHI_ENABLE_WGPU=OFF"
+    (lib.cmakeBool "SLANG_RHI_ENABLE_OPTIX" false)
+    (lib.cmakeBool "SLANG_RHI_ENABLE_VULKAN" false)
+    (lib.cmakeBool "SLANG_RHI_ENABLE_METAL" false)
+    (lib.cmakeBool "SLANG_RHI_ENABLE_WGPU" false)
   ]
   ++ lib.optionals withGlslang [
-    "-DSLANG_USE_SYSTEM_SPIRV_TOOLS=ON"
-    "-DSLANG_USE_SYSTEM_GLSLANG=ON"
+    (lib.cmakeBool "SLANG_USE_SYSTEM_SPIRV_TOOLS" true)
+    (lib.cmakeBool "SLANG_USE_SYSTEM_GLSLANG" true)
   ]
-  ++ lib.optional (!withGlslang) "-DSLANG_ENABLE_SLANG_GLSLANG=OFF";
+  ++ lib.optionals (!withGlslang) [
+    (lib.cmakeBool "SLANG_ENABLE_SLANG_GLSLANG" false)
+  ];
 
   postInstall = ''
     mkdir -p $dev/lib
