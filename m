From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openvino-tokenizers: 2026.4.0.0 -> 2026.4.1.0
Date: Thu, 19 Nov 2026 21:11:33 +0000
Message-ID: <590603.patch.1e74af55834d@nixpkgs.nixlore.dev>
In-Reply-To: <590603@nixpkgs.nixlore.dev>
References: <590603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590603/commits/1e74af55834d970838fb9a082e9da039f684990a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/2026.4.1.0
---
 .../op/openvino-tokenizers/package.nix        | 19 ++++++++++---------
 ...m-pcre2-and-sentencepiece-binary-dir.patch | 14 +++++++-------
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/op/openvino-tokenizers/package.nix b/pkgs/by-name/op/openvino-tokenizers/package.nix
index 9d5eca73ff96..b042543f5855 100644
--- a/pkgs/by-name/op/openvino-tokenizers/package.nix
+++ b/pkgs/by-name/op/openvino-tokenizers/package.nix
@@ -11,24 +11,25 @@
   sentencepiece,
 }:
 
+# nixpkgs-update: no auto update
+# version needs to stay in sync with openvino
+
 let
   inherit (lib) cmakeBool cmakeFeature;
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-tokenizers";
-  version = "2026.4.0.0";
+  version = "2026.4.1.0";
 
   __structuredAttrs = true;
 
-  src =
-    assert lib.hasPrefix openvino.version finalAttrs.version;
-    fetchFromGitHub {
-      owner = "openvinotoolkit";
-      repo = "openvino_tokenizers";
-      tag = finalAttrs.version;
-      hash = "sha256-M+HPqxwCZCBxSmpcnaIPBtEniRD9H1lCFgOrqH/eAFQ=";
-    };
+  src = fetchFromGitHub {
+    owner = "openvinotoolkit";
+    repo = "openvino_tokenizers";
+    tag = finalAttrs.version;
+    hash = "sha256-1mTW25PAAC81kAUgdnIrXH011imSxD+RyWIcrwoqq6g=";
+  };
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
index f72cc0c94c09..efbbe3a8672d 100644
--- a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
+++ b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
@@ -1,8 +1,8 @@
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index ec9bbc77..02a30719 100644
+index 1eae63c9..4ebc5f41 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -158,6 +158,7 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
+@@ -161,6 +161,7 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
          "${_sp_src}/third_party/protobuf-lite" # for "google/protobuf/port_def.inc"
          "${_sp_src}/third_party/" # for "absl/strings/string_view.h" and "darts_clone/darts.h"
          "${_sp_src}" # for "third_party/absl/strings/string_view.h"
@@ -10,14 +10,14 @@ index ec9bbc77..02a30719 100644
          )
      else()
        target_include_directories(${TARGET_NAME} SYSTEM PRIVATE
-@@ -182,28 +183,9 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
+@@ -185,28 +186,10 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
  endfunction()
  
  function(ov_tokenizers_link_pcre2 TARGET_NAME)
 -  FetchContent_Declare(
 -      pcre2
--      URL https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.46/pcre2-10.46.zip
--      URL_HASH SHA256=d872153b2d2338f7bc7b6e9bcc2f7f0c8a529c34fe48c538fea0b3a4e062f046
+-      URL https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.48/pcre2-10.48.zip
+-      URL_HASH SHA256=fdd9ecbf74348e0f1906365dcd922745b6675115b20b3a8cdd0e6c83a6db2da0
 -  )
 -  FetchContent_GetProperties(pcre2)
 -  if(NOT pcre2_POPULATED)
@@ -34,10 +34,10 @@ index ec9bbc77..02a30719 100644
 -    add_subdirectory(${pcre2_SOURCE_DIR} ${pcre2_BINARY_DIR} EXCLUDE_FROM_ALL)
 -  endif()
 -
--  target_include_directories(${TARGET_NAME} SYSTEM PRIVATE ${pcre2_BINARY_DIR})
--  target_link_libraries(${TARGET_NAME} PRIVATE pcre2-8)
 +  find_package(PkgConfig REQUIRED)
 +  pkg_check_modules(PCRE2_8 REQUIRED IMPORTED_TARGET libpcre2-8)
+   target_include_directories(${TARGET_NAME} SYSTEM PRIVATE ${pcre2_BINARY_DIR})
+-  target_link_libraries(${TARGET_NAME} PRIVATE pcre2-8)
 +  target_link_libraries(${TARGET_NAME} PRIVATE PkgConfig::PCRE2_8)
    target_compile_definitions(${TARGET_NAME} PRIVATE PCRE2_CODE_UNIT_WIDTH=8)
  endfunction()
