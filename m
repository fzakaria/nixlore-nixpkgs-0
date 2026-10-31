From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ceph: 20.2.4 -> 21.2.0
Date: Sat, 31 Oct 2026 13:39:47 +0000
Message-ID: <581408.patch.41dc709c9572@nixpkgs.nixlore.dev>
In-Reply-To: <581408@nixpkgs.nixlore.dev>
References: <581408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581408/commits/41dc709c957293a2e5850bbccfdb15e5c409f1f5
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/ce/ceph/ceph.nix                 | 16 +++++
 .../ce/ceph/patches/0003-dbstore-expat.patch  | 65 +++++++++++++++++++
 pkgs/by-name/ce/ceph/python-common.nix        | 14 ++--
 pkgs/by-name/ce/ceph/src.nix                  | 35 ++++------
 4 files changed, 100 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/ce/ceph/patches/0003-dbstore-expat.patch

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 7f0a51e8195e..03d11f7efc58 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -27,6 +27,7 @@
   babeltrace,
   ceph-boost,
   bzip2,
+  catch2_3,
   cryptsetup,
   cunit,
   e2fsprogs,
@@ -35,6 +36,7 @@
   gperf,
   graphviz,
   gnugrep,
+  grpc,
   gtest,
   icu,
   kmod,
@@ -52,6 +54,7 @@
   oath-toolkit,
   openldap,
   parted,
+  protobuf,
   ceph-python-env,
   rdkafka,
   ceph-rocksdb,
@@ -163,6 +166,7 @@ stdenv.mkDerivation {
     ceph-python-env
     ceph-python-env.pkgs.python # for the toPythonPath function
     ceph-python-env.pkgs.wrapPython
+    ceph-python-env.pkgs.pip # for rados cython?
     which
     (ensureNewerSourcesHook { year = "1980"; })
     # for building docs/man-pages presumably
@@ -177,6 +181,7 @@ stdenv.mkDerivation {
       babeltrace
       ceph-boost
       bzip2
+      catch2_3
       # Adding `ceph-python-env` here adds the env's `site-packages` to `PYTHONPATH` during the build.
       # This is important, otherwise the build system may not find the Python deps and then
       # silently skip installing ceph-volume and other Ceph python tools.
@@ -185,6 +190,7 @@ stdenv.mkDerivation {
       cunit
       e2fsprogs # according to `debian/control` file, `ceph-volume` is supposed to use it
       gperf
+      grpc
       gtest
       icu
       libcap
@@ -203,6 +209,7 @@ stdenv.mkDerivation {
       optLibs3
       optYasm
       parted # according to `debian/control` file, used by `src/ceph-volume/ceph_volume/util/disk.py`
+      protobuf
       rdkafka
       ceph-rocksdb
       snappy
@@ -241,6 +248,11 @@ stdenv.mkDerivation {
     "${placeholder "out"}/${ceph-python-env.sitePackages}"
   ];
 
+  postPatch = ''
+    # apparently the fix for the messed up shebang was not backported to the then-unreleased 21.2.0
+    sed -i -E '/^#([^!]|$)/d' src/qatlib/autogen.sh src/qatzip/autogen.sh
+  '';
+
   # * `unset AS` because otherwise the Ceph CMake build errors with
   #       configure: error: No modern nasm or yasm found as required. Nasm should be v2.11.01 or later (v2.13 for AVX512) and yasm should be 1.2.0 or later.
   #   because the code at
@@ -280,6 +292,9 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     (lib.cmakeOptionType "path" "CMAKE_INSTALL_DATADIR" "${placeholder "lib"}/lib")
+    # avoid grpc conflicts, see https://github.com/protocolbuffers/protobuf/issues/18307#issuecomment-2813940391
+    (lib.cmakeBool "CMAKE_FIND_PACKAGE_PREFER_CONFIG" true)
+    (lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true) # remove
 
     (lib.cmakeBool "WITH_CEPHFS_SHELL" true)
     (lib.cmakeBool "WITH_SYSTEMD" withSystemd)
@@ -311,6 +326,7 @@ stdenv.mkDerivation {
     # Use our own libraries, where possible
     (lib.cmakeBool "WITH_SYSTEM_ARROW" true) # Only used if other options enable Arrow support.
     (lib.cmakeBool "WITH_SYSTEM_BOOST" true)
+    (lib.cmakeBool "WITH_SYSTEM_CATCH2" true)
     (lib.cmakeBool "WITH_SYSTEM_GTEST" true)
     (lib.cmakeBool "WITH_SYSTEM_ROCKSDB" true)
     (lib.cmakeBool "WITH_SYSTEM_UTF8PROC" true)
diff --git a/pkgs/by-name/ce/ceph/patches/0003-dbstore-expat.patch b/pkgs/by-name/ce/ceph/patches/0003-dbstore-expat.patch
new file mode 100644
index 000000000000..ef75a2d4538c
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/patches/0003-dbstore-expat.patch
@@ -0,0 +1,65 @@
+From aafe4fba5cd62d7075fd170e1319258fc3fa07ab Mon Sep 17 00:00:00 2001
+From: benaryorg <binary@benary.org>
+Date: Wed, 28 Oct 2026 20:44:38 +0000
+Subject: [PATCH] rgw: allow dbstore-bin to link expat
+
+```text
+[ 98%] Linking CXX executable ../../../../bin/dbstore-bin
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: ../../../../lib/librgw_common.a(rgw_xml.cc.o): in function `RGWXMLParser::~RGWXMLParser()':
+rgw_xml.cc:(.text+0xd01): undefined reference to `XML_ParserFree'
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: ../../../../lib/librgw_common.a(rgw_xml.cc.o): in function `RGWXMLParser::RGWXMLParser()':
+rgw_xml.cc:(.text+0x3790): undefined reference to `XML_ParserCreate'
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: ../../../../lib/librgw_common.a(rgw_xml.cc.o): in function `RGWXMLParser::init()':
+rgw_xml.cc:(.text+0x37f1): undefined reference to `XML_SetElementHandler'
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: rgw_xml.cc:(.text+0x3804): undefined reference to `XML_SetCharacterDataHandler'
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: rgw_xml.cc:(.text+0x3813): undefined reference to `XML_SetUserData'
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: ../../../../lib/librgw_common.a(rgw_xml.cc.o): in function `RGWXMLParser::parse(char const*, int, int)':
+rgw_xml.cc:(.text+0x38e1): undefined reference to `XML_Parse'
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: rgw_xml.cc:(.text+0x3918): undefined reference to `XML_GetErrorCode'
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: rgw_xml.cc:(.text+0x391f): undefined reference to `XML_ErrorString'
+/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: rgw_xml.cc:(.text+0x392e): undefined reference to `XML_GetCurrentLineNumber'
+collect2: error: ld returned 1 exit status
+make[2]: *** [src/rgw/driver/dbstore/CMakeFiles/dbstore-bin.dir/build.make:162: bin/dbstore-bin] Error 1
+make[1]: *** [CMakeFiles/Makefile2:12054: src/rgw/driver/dbstore/CMakeFiles/dbstore-bin.dir/all] Error 2
+```
+
+Signed-off-by: benaryorg <binary@benary.org>
+---
+ src/rgw/CMakeLists.txt                | 1 +
+ src/rgw/driver/dbstore/CMakeLists.txt | 8 +++++++-
+ 2 files changed, 8 insertions(+), 1 deletion(-)
+
+diff --git a/src/rgw/CMakeLists.txt b/src/rgw/CMakeLists.txt
+index aebcc19d56ae1aa1a3e20edaf82c1ad6c08d508a..e64b14440c16fec945e46b1c113bf0710ad99bc6 100644
+--- a/src/rgw/CMakeLists.txt
++++ b/src/rgw/CMakeLists.txt
+@@ -317,6 +317,7 @@ target_link_libraries(rgw_common
+     OATH::OATH
+     dmclock::dmclock
+     ${CURL_LIBRARIES}
++    expat
+     ${EXPAT_LIBRARIES}
+     ${ARROW_LIBRARIES}
+     ${ARROW_FLIGHT_LIBRARIES}
+diff --git a/src/rgw/driver/dbstore/CMakeLists.txt b/src/rgw/driver/dbstore/CMakeLists.txt
+index 0226c3afb02039b4bdf9bd338908d72fe571449e..d6bb6bab75f4f82a1b5c370404442d50c1839412 100644
+--- a/src/rgw/driver/dbstore/CMakeLists.txt
++++ b/src/rgw/driver/dbstore/CMakeLists.txt
+@@ -37,7 +37,13 @@ if(WITH_JAEGER)
+   list(APPEND link_targets jaeger_base)
+ endif()
+ list(APPEND link_targets rgw_common)
+-target_link_libraries(dbstore_lib PUBLIC ${link_targets})
++find_package(EXPAT REQUIRED)
++target_link_libraries(dbstore_lib
++	PRIVATE
++	${EXPAT_LIBRARIES}
++	PUBLIC
++	${link_targets}
++)
+ 
+ set (CMAKE_LINK_LIBRARIES ${CMAKE_LINK_LIBRARIES} dbstore_lib)
+ 
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
index 5782719df6b2..cf22193060ee 100644
--- a/pkgs/by-name/ce/ceph/python-common.nix
+++ b/pkgs/by-name/ce/ceph/python-common.nix
@@ -14,21 +14,13 @@ ceph-python.pkgs.buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${ceph-src.name}/src/python-common";
 
-  postPatch =
-    # upstream hardcodes a placeholder version which does not track the Ceph release
-    ''
-      substituteInPlace setup.py \
-        --replace-fail \
-          "version='1.0.0'" \
-          "version='${finalAttrs.version}'"
-    '';
-
   build-system = with ceph-python.pkgs; [
     setuptools
   ];
 
   dependencies = with ceph-python.pkgs; [
     pyyaml
+    cryptography
   ];
 
   pythonImportsCheck = [ "ceph" ];
@@ -37,6 +29,10 @@ ceph-python.pkgs.buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  nativeBuildInputs = with ceph-python.pkgs; [
+    pyprojectVersionPatchHook
+  ];
+
   disabledTests = [
     # requires network access
     "test_valid_addr"
diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
index b6e9c5f419e1..fd7029e6772f 100644
--- a/pkgs/by-name/ce/ceph/src.nix
+++ b/pkgs/by-name/ce/ceph/src.nix
@@ -6,11 +6,11 @@
 
 applyPatches (final: {
   pname = "ceph-src";
-  version = "20.2.4";
+  version = "21.2.0";
 
   src = fetchurl {
     url = "https://download.ceph.com/tarballs/ceph-${final.version}.tar.gz";
-    hash = "sha256-XzRWkkGiiQRGuTHwbNhE+TvKZl90CiBjFCnS1Vsemzc=";
+    hash = "sha256-gtPAJgkWG94TDHxBwzxfiztZGFzep355KbveLLxm44U=";
   };
 
   patches = [
@@ -23,6 +23,16 @@ applyPatches (final: {
       stripLen = 1;
       hash = "sha256-0jn5X4jIdluCufFXWHeO6skMz6XQpliHkC1tPLK6dbk=";
     })
+    # revert the upstream change to the way the directory for systemd units is located
+    # The new way seemingly cannot be overridden, and resolves to the location that *systemd* places its units.
+    # With Nix guarding the access to /nix/store, this fails.
+    # See: https://github.com/ceph/ceph/pull/43993
+    (fetchpatch2 {
+      name = "ceph-systemd-unit-dir.patch";
+      url = "https://github.com/ceph/ceph/pull/43993.diff?full_index=1";
+      hash = "sha256-00jW3Mp9q/Z1/83Dpu2Q7HJqeDQZPZCV8AsNznhUigw=";
+      revert = true;
+    })
     # arrow-cpp 24 dropped the `arrow/util/span.h` header and switched its
     # parquet encryption API from `arrow::util::span` to `std::span`.
     # Must be applied on top of the s3select patch above, which introduces the
@@ -31,24 +41,7 @@ applyPatches (final: {
     # fixes issues when python3 is not on the PATH
     # See: https://github.com/ceph/ceph/pull/67904
     ./patches/0001-mgr-python-interpreter.patch
-    # fixes compilation on the gcc version present in nixos-unstable
-    # See: https://github.com/ceph/ceph/pull/67081
-    (fetchpatch2 {
-      name = "ceph-20.2.1-backport-gcc16-fixes.patch";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/ceph-20.2.1-backport-gcc16-fixes.patch?h=ceph&id=b158fda8a3e3834a7aa362954dc17077dc46f609";
-      hash = "sha256-uLl20Sdd+JJFWqbMHIZRt53OpGRXlTaceajgpzYCaTM=";
-      excludes = [
-        # these cause CMake dependency cycles
-        "src/test/CMakeLists.txt"
-        "src/rgw/CMakeLists.txt"
-      ];
-    })
-    # fixes compilation on the gcc version present in nixos-unstable
-    # See: https://github.com/ceph/ceph/pull/69166
-    (fetchpatch2 {
-      name = "ceph-20.2.4-radosgw-gcc16-fixes.patch";
-      url = "https://github.com/ceph/ceph/pull/69166.patch?full_index=1";
-      hash = "sha256-yaqOrmw0ZItT2efzNfpDqjTRsva8VN0R+TLqbTX0snc=";
-    })
+    # allows bin/dbstore-bin to compile without linker errors due to missing expat
+    ./patches/0003-dbstore-expat.patch
   ];
 })
