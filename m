From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openvino-tokenizers: 2026.3.0.0 -> 2026.3.1.0
Date: Wed, 26 Aug 2026 12:41:09 +0000
Message-ID: <556726.patch.d8c81ffe56b6@nixpkgs.nixlore.dev>
In-Reply-To: <556726@nixpkgs.nixlore.dev>
References: <556726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556726/commits/d8c81ffe56b6f789b429820a6c257d6cad0bc2f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/2026.3.1.0
---
 pkgs/by-name/op/openvino-tokenizers/package.nix        |  4 ++--
 ...use-system-pcre2-and-sentencepiece-binary-dir.patch | 10 +++++++---
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openvino-tokenizers/package.nix b/pkgs/by-name/op/openvino-tokenizers/package.nix
index 00e3d36ed23e..ed5ed1b7dd8e 100644
--- a/pkgs/by-name/op/openvino-tokenizers/package.nix
+++ b/pkgs/by-name/op/openvino-tokenizers/package.nix
@@ -17,7 +17,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-tokenizers";
-  version = "2026.3.0.0";
+  version = "2026.3.1.0";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "openvinotoolkit";
       repo = "openvino_tokenizers";
       tag = finalAttrs.version;
-      hash = "sha256-Fb+AWG3l4HfC71E0YCcxnV/E7wCVVTCc55gPIix6wI4=";
+      hash = "sha256-vaNL/M6PaIi63Pty6b7SvZyQxHwg9jKejzLLvY8grCc=";
     };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
index 1a20d5dc5462..f72cc0c94c09 100644
--- a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
+++ b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
@@ -1,6 +1,8 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index ec9bbc77..02a30719 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -156,6 +156,7 @@
+@@ -158,6 +158,7 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
          "${_sp_src}/third_party/protobuf-lite" # for "google/protobuf/port_def.inc"
          "${_sp_src}/third_party/" # for "absl/strings/string_view.h" and "darts_clone/darts.h"
          "${_sp_src}" # for "third_party/absl/strings/string_view.h"
@@ -8,7 +10,7 @@
          )
      else()
        target_include_directories(${TARGET_NAME} SYSTEM PRIVATE
-@@ -180,27 +181,9 @@
+@@ -182,28 +183,9 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
  endfunction()
  
  function(ov_tokenizers_link_pcre2 TARGET_NAME)
@@ -24,6 +26,7 @@
 -    set(CMAKE_POLICY_DEFAULT_CMP0077 NEW)
 -    set(CMAKE_POLICY_DEFAULT_CMP0126 NEW)
 -    set(PCRE2_SUPPORT_JIT ON)
+-    set(PCRE2_LINK_SIZE 3 CACHE STRING "PCRE2 internal link size" FORCE)
 -    set(PCRE2_STATIC_PIC ON)
 -    set(PCRE2_BUILD_TESTS OFF)
 -    set(PCRE2_BUILD_PCRE2GREP OFF)
@@ -37,4 +40,5 @@
 +  pkg_check_modules(PCRE2_8 REQUIRED IMPORTED_TARGET libpcre2-8)
 +  target_link_libraries(${TARGET_NAME} PRIVATE PkgConfig::PCRE2_8)
    target_compile_definitions(${TARGET_NAME} PRIVATE PCRE2_CODE_UNIT_WIDTH=8)
- endfunction()
\ No newline at end of file
+ endfunction()
+ 
