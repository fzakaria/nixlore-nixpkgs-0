From: "AsbjornOlling" <asbjornolling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: 6134 -> 6202
Date: Tue, 19 Aug 2025 09:50:51 +0000
Message-ID: <434947.patch.38658f5d17bd@nixpkgs.nixlore.dev>
In-Reply-To: <434947@nixpkgs.nixlore.dev>
References: <434947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434947/commits/38658f5d17bd93fb230deb3db7b4042ad2b990c1
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/disable_bfloat16.patch | 15 ---------------
 pkgs/by-name/ll/llama-cpp/package.nix            |  6 ++----
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/ll/llama-cpp/disable_bfloat16.patch

diff --git a/pkgs/by-name/ll/llama-cpp/disable_bfloat16.patch b/pkgs/by-name/ll/llama-cpp/disable_bfloat16.patch
deleted file mode 100644
index 38388e2b82dc..000000000000
--- a/pkgs/by-name/ll/llama-cpp/disable_bfloat16.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-index b97e7bf9..9cdc62a4 100644
---- a/ggml/src/ggml-vulkan/CMakeLists.txt
-+++ b/ggml/src/ggml-vulkan/CMakeLists.txt
-@@ -70,11 +70,5 @@ if (Vulkan_FOUND)
-         "GGML_VULKAN_INTEGER_DOT_GLSLC_SUPPORT"
-     )
-
--    test_shader_extension_support(
--        "GL_EXT_bfloat16"
--        "${CMAKE_CURRENT_SOURCE_DIR}/vulkan-shaders/test_bfloat16_support.comp"
--        "GGML_VULKAN_BFLOAT16_GLSLC_SUPPORT"
--    )
--
-     target_link_libraries(ggml-vulkan PRIVATE Vulkan::Vulkan)
-     target_include_directories(ggml-vulkan PRIVATE ${CMAKE_CURRENT_BINARY_DIR})
diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 9a76c27bbadf..361e25b92f25 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -72,13 +72,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "llama-cpp";
-  version = "6134";
+  version = "6202";
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-J/Z6xrCfdSkf504AGiOmgRqgrOUXXTpqq5BpXwgOI4g=";
+    hash = "sha256-bssXy4fGndq4r1B1+veR30ewz2Tuan0bhXm0+QumFWU=";
     leaveDotGit = true;
     postFetch = ''
       git -C "$out" rev-parse --short HEAD > $out/COMMIT
@@ -86,8 +86,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  patches = lib.optionals vulkanSupport [ ./disable_bfloat16.patch ];
-
   postPatch = ''
     # Workaround for local-ai package which overrides this package to an older llama-cpp
     if [ -f ./ggml/src/ggml-metal.m ]; then
