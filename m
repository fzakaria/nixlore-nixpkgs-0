From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffe: fix linking against protobuf with abseil
Date: Mon, 09 Nov 2026 01:06:25 +0000
Message-ID: <585207.patch.33b7aa3bccc5@nixpkgs.nixlore.dev>
In-Reply-To: <585207@nixpkgs.nixlore.dev>
References: <585207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585207/commits/33b7aa3bccc5edb4bf00f0482c6206527e9cf98c
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protobuf's headers inline calls into abseil logging, but caffe's
FindProtobuf-based detection only links libprotobuf.so, so every tool
executable failed with "DSO missing from command line" for
libabsl_log_internal_message. Use protobuf's CMake config instead so
protobuf::libprotobuf brings in its abseil link dependencies.

Fixes #562949
---
 pkgs/by-name/ca/caffe/package.nix           |  1 +
 pkgs/by-name/ca/caffe/protobuf-config.patch | 22 +++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ca/caffe/protobuf-config.patch

diff --git a/pkgs/by-name/ca/caffe/package.nix b/pkgs/by-name/ca/caffe/package.nix
index 2ed1e7d4f47b..791edd927ffa 100644
--- a/pkgs/by-name/ca/caffe/package.nix
+++ b/pkgs/by-name/ca/caffe/package.nix
@@ -116,6 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./cmake-minimum-required.patch
     ./darwin.patch
     ./glog-cmake.patch
+    ./protobuf-config.patch
     ./random-shuffle.patch
     ./random-shuffle-includes.patch
     (fetchpatch {
diff --git a/pkgs/by-name/ca/caffe/protobuf-config.patch b/pkgs/by-name/ca/caffe/protobuf-config.patch
new file mode 100644
index 000000000000..4005a57a905f
--- /dev/null
+++ b/pkgs/by-name/ca/caffe/protobuf-config.patch
@@ -0,0 +1,22 @@
+Use protobuf's CMake config instead of the FindProtobuf module.
+
+protobuf >= 22 depends on abseil, and its headers inline calls into
+absl logging. FindProtobuf only yields libprotobuf.so, so executables
+linking against it fail with "DSO missing from command line" for
+libabsl_log_internal_message. The protobuf::libprotobuf target from the
+CMake config carries the abseil link dependencies.
+
+--- a/cmake/ProtoBuf.cmake
++++ b/cmake/ProtoBuf.cmake
+@@ -1,7 +1,10 @@
+ # Finds Google Protocol Buffers library and compilers and extends
+ # the standard cmake script with version and python generation support
+ 
+-find_package( Protobuf REQUIRED )
++set(protobuf_MODULE_COMPATIBLE ON CACHE BOOL "")
++find_package( Protobuf CONFIG REQUIRED )
++set(PROTOBUF_INCLUDE_DIR ${Protobuf_INCLUDE_DIRS})
++set(PROTOBUF_LIBRARIES protobuf::libprotobuf)
+ list(APPEND Caffe_INCLUDE_DIRS PUBLIC ${PROTOBUF_INCLUDE_DIR})
+ list(APPEND Caffe_LINKER_LIBS PUBLIC ${PROTOBUF_LIBRARIES})
+ 
