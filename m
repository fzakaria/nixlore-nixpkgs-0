From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: fully vendored rocksdb
Date: Mon, 13 Apr 2026 18:43:16 +0000
Message-ID: <509666.patch.1cf4c7c37644@nixpkgs.nixlore.dev>
In-Reply-To: <509666@nixpkgs.nixlore.dev>
References: <509666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509666/commits/1cf4c7c3764417ff03a03afb5cf985d65c4f5794
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since rocksdb 7.10 breaks Ceph, but is also the latest 7.x version *nixpkgs* packages, we need to get 7.9.
We are vendoring this as a full copy as we should not be vendoring using `overrideAttrs` as per [pkgs/README.md](https://github.com/nixos/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs).

This commit does not change the derivation of rocksdb due to the exact copy.
*ceph-rocksdb* evaluates to `f6q6w6pxalgv1mdjxv67vkg8i986y7k1-rocksdb-7.9.2` before and after.

```bash
nix eval --impure --raw --expr '((import ./. {}).ceph.overrideScope (_: _: {})).ceph-rocksdb'
```

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/ce/ceph/rocksdb.nix              |  14 --
 pkgs/by-name/ce/ceph/rocksdb/default.nix      | 135 ++++++++++++++++++
 .../ce/ceph/rocksdb/fix-findliburing.patch    |  29 ++++
 pkgs/by-name/ce/ceph/scope.nix                |   4 +-
 4 files changed, 167 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/by-name/ce/ceph/rocksdb.nix
 create mode 100644 pkgs/by-name/ce/ceph/rocksdb/default.nix
 create mode 100644 pkgs/by-name/ce/ceph/rocksdb/fix-findliburing.patch

diff --git a/pkgs/by-name/ce/ceph/rocksdb.nix b/pkgs/by-name/ce/ceph/rocksdb.nix
deleted file mode 100644
index 27a317029ef2..000000000000
--- a/pkgs/by-name/ce/ceph/rocksdb.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  rocksdb,
-  fetchFromGitHub,
-}:
-
-rocksdb.overrideAttrs rec {
-  version = "7.9.2";
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "rocksdb";
-    tag = "v${version}";
-    hash = "sha256-5P7IqJ14EZzDkbjaBvbix04ceGGdlWBuVFH/5dpD5VM=";
-  };
-}
diff --git a/pkgs/by-name/ce/ceph/rocksdb/default.nix b/pkgs/by-name/ce/ceph/rocksdb/default.nix
new file mode 100644
index 000000000000..fe26bf9c0e0f
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/rocksdb/default.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  bzip2,
+  lz4,
+  snappy,
+  zlib,
+  zstd,
+  windows,
+  enableJemalloc ? false,
+  jemalloc,
+  enableLiburing ? stdenv.hostPlatform.isLinux,
+  liburing,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  sse42Support ? stdenv.hostPlatform.sse4_2Support,
+  ceph-meta,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocksdb";
+  version = "7.9.2";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "rocksdb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5P7IqJ14EZzDkbjaBvbix04ceGGdlWBuVFH/5dpD5VM=";
+  };
+
+  patches = lib.optional (
+    lib.versionAtLeast finalAttrs.version "6.29.3" && enableLiburing
+  ) ./fix-findliburing.patch;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  propagatedBuildInputs = [
+    bzip2
+    lz4
+    snappy
+    zlib
+    zstd
+  ];
+
+  buildInputs =
+    lib.optional enableJemalloc jemalloc
+    ++ lib.optional enableLiburing liburing
+    ++ lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
+
+  outputs = [
+    "out"
+    "tools"
+  ];
+
+  cmakeFlags = [
+    "-DPORTABLE=1"
+    "-DWITH_JEMALLOC=${if enableJemalloc then "1" else "0"}"
+    "-DWITH_LIBURING=${if enableLiburing then "1" else "0"}"
+    "-DWITH_JNI=0"
+    "-DWITH_BENCHMARK_TOOLS=0"
+    "-DWITH_TESTS=1"
+    "-DWITH_TOOLS=0"
+    "-DWITH_CORE_TOOLS=1"
+    "-DWITH_BZ2=1"
+    "-DWITH_LZ4=1"
+    "-DWITH_SNAPPY=1"
+    "-DWITH_ZLIB=1"
+    "-DWITH_ZSTD=1"
+    "-DWITH_GFLAGS=0"
+    "-DUSE_RTTI=1"
+    "-DROCKSDB_INSTALL_ON_WINDOWS=YES" # harmless elsewhere
+    (lib.optional sse42Support "-DFORCE_SSE42=1")
+    "-DFAIL_ON_WARNINGS=NO"
+  ]
+  ++ lib.optional (!enableShared) "-DROCKSDB_BUILD_SHARED=0";
+
+  # otherwise "cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]"
+  hardeningDisable = lib.optional stdenv.hostPlatform.isWindows "format";
+
+  postPatch =
+    lib.optionalString (lib.versionOlder finalAttrs.version "8") ''
+      # Fix gcc-13 build failures due to missing <cstdint> and
+      # <system_error> includes, fixed upstyream sice 8.x
+      sed -e '1i #include <cstdint>' -i db/compaction/compaction_iteration_stats.h
+      sed -e '1i #include <cstdint>' -i table/block_based/data_block_hash_index.h
+      sed -e '1i #include <cstdint>' -i util/string_util.h
+      sed -e '1i #include <cstdint>' -i include/rocksdb/utilities/checkpoint.h
+    ''
+    + lib.optionalString (lib.versionOlder finalAttrs.version "10.4.2") ''
+      # Fix gcc-15 build failures due to missing <cstdint>
+      sed -e '1i #include <cstdint>' -i db/blob/blob_file_meta.h
+      sed -e '1i #include <cstdint>' -i include/rocksdb/sst_partitioner.h
+      sed -e '1i #include <cstdint>' -i include/rocksdb/write_batch_base.h
+      # Some older versions don't have this
+      sed -e '1i #include <cstdint>' -i include/rocksdb/trace_record.h || true
+    ''
+    + lib.optionalString (lib.versionOlder finalAttrs.version "7") ''
+      # Fix gcc-13 build failures due to missing <cstdint> and
+      # <system_error> includes, fixed upstyream sice 7.x
+      sed -e '1i #include <system_error>' -i third-party/folly/folly/synchronization/detail/ProxyLockable-inl.h
+    '';
+
+  preInstall = ''
+    mkdir -p $tools/bin
+    cp tools/{ldb,sst_dump}${stdenv.hostPlatform.extensions.executable} $tools/bin/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ls -1 $tools/bin/* | xargs -I{} install_name_tool -change "@rpath/librocksdb.${lib.versions.major finalAttrs.version}.dylib" $out/lib/librocksdb.dylib {}
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isLinux && enableShared) ''
+    ls -1 $tools/bin/* | xargs -I{} patchelf --set-rpath $out/lib:${lib.getLib stdenv.cc.cc}/lib {}
+  '';
+
+  # Old version doesn't ship the .pc file, new version puts wrong paths in there.
+  postFixup = ''
+    if [ -f "$out"/lib/pkgconfig/rocksdb.pc ]; then
+      substituteInPlace "$out"/lib/pkgconfig/rocksdb.pc \
+        --replace '="''${prefix}//' '="/'
+    fi
+  '';
+
+  meta = {
+    homepage = "https://rocksdb.org";
+    description = "Library that provides an embeddable, persistent key-value store for fast storage";
+    changelog = "https://github.com/facebook/rocksdb/raw/v${finalAttrs.version}/HISTORY.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    inherit (ceph-meta { }) maintainers;
+  };
+})
diff --git a/pkgs/by-name/ce/ceph/rocksdb/fix-findliburing.patch b/pkgs/by-name/ce/ceph/rocksdb/fix-findliburing.patch
new file mode 100644
index 000000000000..c546577813ce
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/rocksdb/fix-findliburing.patch
@@ -0,0 +1,29 @@
+From 23432b7958ecea64b49ba680767ea5dc696768c9 Mon Sep 17 00:00:00 2001
+From: Benjamin Lee <benjamin@computer.surgery>
+Date: Sun, 26 May 2024 17:17:01 -0700
+Subject: [PATCH] fix findliburing
+
+`find_package(... NAMES lib*)` is basically always wrong. The previous
+code was just hardcoding the static library path to work around the fact
+that this doesn't work. This breaks the build when only dynamic liburing
+builds are available.
+---
+ cmake/modules/Finduring.cmake | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/cmake/modules/Finduring.cmake b/cmake/modules/Finduring.cmake
+index 8cb14cb27..87f2df474 100644
+--- a/cmake/modules/Finduring.cmake
++++ b/cmake/modules/Finduring.cmake
+@@ -7,7 +7,7 @@
+ find_path(uring_INCLUDE_DIR
+   NAMES liburing.h)
+ find_library(uring_LIBRARIES
+-  NAMES liburing.a liburing)
++  NAMES uring)
+ 
+ include(FindPackageHandleStandardArgs)
+ find_package_handle_standard_args(uring
+-- 
+2.44.0
+
diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
index 6efdb5319cdf..9d354629fa27 100644
--- a/pkgs/by-name/ce/ceph/scope.nix
+++ b/pkgs/by-name/ce/ceph/scope.nix
@@ -2,7 +2,9 @@
 
 # the README.md in the same directory contains further information on why this requires a scope
 lib.makeScope pkgs.newScope (self: {
-  ceph-rocksdb = self.callPackage ./rocksdb.nix { };
+  # 7.9 is the last version Ceph manages to compile (and run) against
+  # This will likely remain vendored until Ceph itself bumps its *src/rocksdb* submodule to something newer.
+  ceph-rocksdb = self.callPackage ./rocksdb { };
 
   # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
   ceph-python = self.callPackage ({ python312 }: python312) { };
