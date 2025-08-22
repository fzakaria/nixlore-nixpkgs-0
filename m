From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shader-slang: 2025.12.1 -> 2025.14.3
Date: Fri, 22 Aug 2025 19:57:23 +0000
Message-ID: <435962.patch.f0d61f002420@nixpkgs.nixlore.dev>
In-Reply-To: <435962@nixpkgs.nixlore.dev>
References: <435962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435962/commits/f0d61f002420e9a92c1d28127617f14027fb7b0b
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/shader-slang/slang/releases/tag/v2025.13
- https://github.com/shader-slang/slang/releases/tag/v2025.13.1
- https://github.com/shader-slang/slang/releases/tag/v2025.13.2
- https://github.com/shader-slang/slang/releases/tag/v2025.14
- https://github.com/shader-slang/slang/releases/tag/v2025.14.1
- https://github.com/shader-slang/slang/releases/tag/v2025.14.2
- https://github.com/shader-slang/slang/releases/tag/v2025.14.3
---
 pkgs/by-name/sh/shader-slang/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 78edfe7f43ac..b45b51197a47 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.12.1";
+  version = "2025.14.3";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5M/sKoCFVGW4VcOPzL8dVhTuo+esjINPXw76fnO7OEw=";
+    hash = "sha256-tHLm0XmS5vV+o3VmFHWG8wZnrb0p63Nz1zVyvc/e5+s=";
     fetchSubmodules = true;
   };
 
@@ -114,13 +114,14 @@ stdenv.mkDerivation (finalAttrs: {
     # Handled by separateDebugInfo so we don't need special installation handling
     "-DSLANG_ENABLE_SPLIT_DEBUG_INFO=OFF"
     "-DSLANG_VERSION_FULL=v${finalAttrs.version}-nixpkgs"
-    # slang-rhi tries to download WebGPU dawn binaries, and as stated on
-    # https://github.com/shader-slang/slang-rhi is "under active refactoring
-    # and development, and is not yet ready for general use."
-    "-DSLANG_ENABLE_SLANG_RHI=OFF"
     "-DSLANG_USE_SYSTEM_MINIZ=ON"
     "-DSLANG_USE_SYSTEM_LZ4=ON"
     "-DSLANG_SLANG_LLVM_FLAVOR=${if withLLVM then "USE_SYSTEM_LLVM" else "DISABLE"}"
+    # slang-rhi tries to download headers and precompiled binaries for these backends
+    "-DSLANG_RHI_ENABLE_OPTIX=OFF"
+    "-DSLANG_RHI_ENABLE_VULKAN=OFF"
+    "-DSLANG_RHI_ENABLE_METAL=OFF"
+    "-DSLANG_RHI_ENABLE_WGPU=OFF"
   ]
   ++ lib.optionals withGlslang [
     "-DSLANG_USE_SYSTEM_SPIRV_TOOLS=ON"
