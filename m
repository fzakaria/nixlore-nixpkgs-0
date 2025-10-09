From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] shader-slang: 2025.17.2 -> 2025.18.2
Date: Thu, 09 Oct 2025 14:05:04 +0000
Message-ID: <450298.patch.2d4919385382@nixpkgs.nixlore.dev>
In-Reply-To: <450298@nixpkgs.nixlore.dev>
References: <450298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450298/commits/2d4919385382b699f3a173458251a27599448841
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/shader-slang/slang/releases/tag/v2025.18
- https://github.com/shader-slang/slang/releases/tag/v2025.18.1
- https://github.com/shader-slang/slang/releases/tag/v2025.18.2
---
 .../sh/shader-slang/2-glslang-15.patch        | 45 -------------------
 pkgs/by-name/sh/shader-slang/package.nix      | 27 +++++------
 2 files changed, 14 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shader-slang/2-glslang-15.patch

diff --git a/pkgs/by-name/sh/shader-slang/2-glslang-15.patch b/pkgs/by-name/sh/shader-slang/2-glslang-15.patch
deleted file mode 100644
index 602cabc0c5d6..000000000000
--- a/pkgs/by-name/sh/shader-slang/2-glslang-15.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/source/slang-glslang/slang-glslang.cpp b/source/slang-glslang/slang-glslang.cpp
-index 4abcada6..0f63a64e 100644
---- a/source/slang-glslang/slang-glslang.cpp
-+++ b/source/slang-glslang/slang-glslang.cpp
-@@ -1,8 +1,7 @@
- // slang-glslang.cpp
- #include "slang-glslang.h"
- 
--#include "SPIRV/GlslangToSpv.h"
--#include "glslang/MachineIndependent/localintermediate.h"
-+#include "glslang/SPIRV/GlslangToSpv.h"
- #include "glslang/Public/ShaderLang.h"
- #include "slang.h"
- #include "spirv-tools/libspirv.h"
-@@ -17,6 +16,7 @@
- #include <memory>
- #include <mutex>
- #include <sstream>
-+#include <cassert>
- 
- // This is a wrapper to allow us to run the `glslang` compiler
- // in a controlled fashion.
-@@ -718,6 +718,11 @@ static int glslang_compileGLSLToSPIRV(glslang_CompileRequest_1_2 request)
-             return 1;
-         }
- 
-+        if (debugLevel == SLANG_DEBUG_INFO_LEVEL_MAXIMAL)
-+        {
-+            shader->addSourceText(sourceText, sourceTextLength);
-+        }
-+
-         if (request.entryPointName && strlen(request.entryPointName))
-             shader->setEntryPoint(request.entryPointName);
- 
-@@ -741,10 +746,6 @@ static int glslang_compileGLSLToSPIRV(glslang_CompileRequest_1_2 request)
-         auto stageIntermediate = program->getIntermediate((EShLanguage)stage);
-         if (!stageIntermediate)
-             continue;
--        if (debugLevel == SLANG_DEBUG_INFO_LEVEL_MAXIMAL)
--        {
--            stageIntermediate->addSourceText(sourceText, sourceTextLength);
--        }
- 
-         std::vector<unsigned int> spirv;
-         spv::SpvBuildLogger logger;
diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 32c1afc2243f..187be22c7b6d 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -28,26 +28,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.17.2";
+  version = "2025.18.2";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bviodruPqvw2L9E6qSO0ihg9L/qK33A03bpr1bI+xR8=";
+    hash = "sha256-9upf/4Ix4ReV4OlkPMzLMJo4DlAXydQLSEp+GM+tN2g=";
     fetchSubmodules = true;
   };
 
-  patches =
-    lib.optionals withSharedLLVM [
-      # Upstream statically links libllvm and libclang++, resulting in a ~5x increase in binary size.
-      ./1-shared-llvm.patch
-    ]
-    ++ lib.optionals withGlslang [
-      # Upstream depends on glslang 13 and there are minor breaking changes in glslang 15, the version
-      # we ship in nixpkgs.
-      ./2-glslang-15.patch
-    ];
+  patches = lib.optionals withSharedLLVM [
+    # Upstream statically links libllvm and libclang++, resulting in a ~5x increase in binary size.
+    ./1-shared-llvm.patch
+  ];
+
+  postPatch = ''
+    # Header location has moved in glslang 15+
+    substituteInPlace source/slang-glslang/slang-glslang.cpp \
+      --replace-fail '"SPIRV/GlslangToSpv.h"' '"glslang/SPIRV/GlslangToSpv.h"'
+  '';
 
   outputs = [
     "out"
@@ -124,7 +124,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!withGlslang) "-DSLANG_ENABLE_SLANG_GLSLANG=OFF";
 
   postInstall = ''
-    mv "$out/cmake" "$dev/cmake"
+    mkdir -p $dev/lib
+    mv {$out,$dev}/lib/cmake
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
