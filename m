From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reapply "llama-cpp: 6670 -> 6729"
Date: Fri, 10 Oct 2025 23:19:50 +0000
Message-ID: <450836.patch.3c2d4dec333d@nixpkgs.nixlore.dev>
In-Reply-To: <450836@nixpkgs.nixlore.dev>
References: <450836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450836/commits/3c2d4dec333d74854865722db4c869eb0e3efa4f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 611fb3216d9460a0bcba77002522d463a578b442.

Also, drop the vulkan build patch that fails to apply and regardless is
no longer needed for a successful build.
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
index 4fd8d35ddd6f..9df32043c859 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -75,13 +75,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "llama-cpp";
-  version = "6670";
+  version = "6729";
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-B4Qog7RLcre8KB9N+aVUZSJwlkHIIcCxR8jySoxbXoQ=";
+    hash = "sha256-CkPLgzSsiCkSIAp4XetUJszt0+WjPRt+9V9SvRogbVU=";
     leaveDotGit = true;
     postFetch = ''
       git -C "$out" rev-parse --short HEAD > $out/COMMIT
@@ -89,8 +89,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  patches = lib.optionals vulkanSupport [ ./disable_bfloat16.patch ];
-
   nativeBuildInputs = [
     cmake
     ninja
