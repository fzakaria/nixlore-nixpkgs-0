From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] openvino-tokenizers: init at 2026.2.0.0
Date: Wed, 27 May 2026 16:52:39 +0000
Message-ID: <524922.patch.340a0a7ed62a@nixpkgs.nixlore.dev>
In-Reply-To: <524922@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922/commits/340a0a7ed62a0b4046cf4461818c2968860de90c
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openvino-tokenizers/package.nix        | 76 +++++++++++++++++++
 ...m-pcre2-and-sentencepiece-binary-dir.patch | 40 ++++++++++
 2 files changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/op/openvino-tokenizers/package.nix
 create mode 100644 pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch

diff --git a/pkgs/by-name/op/openvino-tokenizers/package.nix b/pkgs/by-name/op/openvino-tokenizers/package.nix
new file mode 100644
index 000000000000..74d1d810ad78
--- /dev/null
+++ b/pkgs/by-name/op/openvino-tokenizers/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+  onetbb,
+  openvino,
+  pcre2,
+  pkg-config,
+  sentencepiece,
+}:
+
+let
+  inherit (lib) cmakeBool cmakeFeature;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openvino-tokenizers";
+  version = "2026.2.0.0";
+
+  __structuredAttrs = true;
+
+  src =
+    assert lib.hasPrefix openvino.version finalAttrs.version;
+    fetchFromGitHub {
+      owner = "openvinotoolkit";
+      repo = "openvino_tokenizers";
+      tag = finalAttrs.version;
+      hash = "sha256-J138ungdkkq1qa5/eEQTgKKtGyx9KHCrQwUsIGkf3mI=";
+    };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    onetbb
+    openvino
+    pcre2
+  ];
+
+  strictDeps = true;
+
+  patches = [
+    # Use system pcre2 via pkg-config rather than FetchContent, and add
+    # sentencepiece's binary dir to the include path so cmake-generated config.h
+    # is found at compile time.
+    ./use-system-pcre2-and-sentencepiece-binary-dir.patch
+  ];
+
+  cmakeFlags = [
+    (cmakeFeature "OpenVINO_DIR" "${openvino}/runtime/cmake")
+    # Supply FetchContent source so nothing is downloaded at build time.
+    (cmakeFeature "FETCHCONTENT_SOURCE_DIR_SENTENCEPIECE" "${sentencepiece.src}")
+    # Install library to standard lib/ rather than runtime/lib/<arch>/
+    (cmakeFeature "OPENVINO_TOKENIZERS_INSTALL_LIBDIR" "lib")
+    (cmakeFeature "OPENVINO_TOKENIZERS_INSTALL_BINDIR" "bin")
+    (cmakeBool "BUILD_CPP_EXTENSION" true)
+    (cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OpenVINO Tokenizers - text tokenisation extensions for OpenVINO";
+    homepage = "https://github.com/openvinotoolkit/openvino_tokenizers";
+    changelog = "https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jpds ];
+  };
+})
diff --git a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
new file mode 100644
index 000000000000..1a20d5dc5462
--- /dev/null
+++ b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
@@ -0,0 +1,40 @@
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -156,6 +156,7 @@
+         "${_sp_src}/third_party/protobuf-lite" # for "google/protobuf/port_def.inc"
+         "${_sp_src}/third_party/" # for "absl/strings/string_view.h" and "darts_clone/darts.h"
+         "${_sp_src}" # for "third_party/absl/strings/string_view.h"
++        "${sentencepiece_BINARY_DIR}" # for "config.h"
+         )
+     else()
+       target_include_directories(${TARGET_NAME} SYSTEM PRIVATE
+@@ -180,27 +181,9 @@
+ endfunction()
+ 
+ function(ov_tokenizers_link_pcre2 TARGET_NAME)
+-  FetchContent_Declare(
+-      pcre2
+-      URL https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.46/pcre2-10.46.zip
+-      URL_HASH SHA256=d872153b2d2338f7bc7b6e9bcc2f7f0c8a529c34fe48c538fea0b3a4e062f046
+-  )
+-  FetchContent_GetProperties(pcre2)
+-  if(NOT pcre2_POPULATED)
+-    FetchContent_Populate(pcre2)
+-
+-    set(CMAKE_POLICY_DEFAULT_CMP0077 NEW)
+-    set(CMAKE_POLICY_DEFAULT_CMP0126 NEW)
+-    set(PCRE2_SUPPORT_JIT ON)
+-    set(PCRE2_STATIC_PIC ON)
+-    set(PCRE2_BUILD_TESTS OFF)
+-    set(PCRE2_BUILD_PCRE2GREP OFF)
+-
+-    add_subdirectory(${pcre2_SOURCE_DIR} ${pcre2_BINARY_DIR} EXCLUDE_FROM_ALL)
+-  endif()
+-
+-  target_include_directories(${TARGET_NAME} SYSTEM PRIVATE ${pcre2_BINARY_DIR})
+-  target_link_libraries(${TARGET_NAME} PRIVATE pcre2-8)
++  find_package(PkgConfig REQUIRED)
++  pkg_check_modules(PCRE2_8 REQUIRED IMPORTED_TARGET libpcre2-8)
++  target_link_libraries(${TARGET_NAME} PRIVATE PkgConfig::PCRE2_8)
+   target_compile_definitions(${TARGET_NAME} PRIVATE PCRE2_CODE_UNIT_WIDTH=8)
+ endfunction()
\ No newline at end of file
