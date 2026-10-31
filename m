From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] WIP: ceph: fix 21.2.0 build
Date: Sat, 31 Oct 2026 13:39:48 +0000
Message-ID: <581408.patch.831e7f4edfbb@nixpkgs.nixlore.dev>
In-Reply-To: <581408@nixpkgs.nixlore.dev>
References: <581408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581408/commits/831e7f4edfbbabaac0c3e282b593e049cb963442
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP because this is 100% LLM written; it builds and passes tests but
I haven't had the time to clean it up yet, only reviewed whether
it does something obviously wrong.

* Install systemd units into `$out` again, by overriding the `pkg-config`
  variables that upstream's `systemd/CMakeLists.txt` now reads with
  `pkg_get_variable()`.
  Since upstream requires CMake >= 3.22, policy `CMP0126` is `NEW`, so the
  normal variable set by `pkg_get_variable()` shadows the
  `-DSYSTEMD_SYSTEM_UNIT_DIR` cache variable, and the units would be
  installed into systemd's own store path.
  This replaces the revert of https://github.com/ceph/ceph/pull/43993,
  which applied only with fuzz, and which put unit files into the `lib`
  output, so that the build failed with a reference cycle between the
  `out` and `lib` outputs (as reported in
  https://github.com/NixOS/nixpkgs/issues/576414).
* Move the shebangs of the vendored qatlib and QATzip `autogen.sh` above
  their license headers with a vendored patch instead of `sed`, so that
  it fails to apply once upstream includes the fix
  (https://github.com/ceph/ceph/pull/73061).
  Fixes https://github.com/NixOS/nixpkgs/issues/576414 for 21.2.0.
* Explain why `pip` is needed, and drop `CMAKE_VERBOSE_MAKEFILE`.

Assisted-By: Claude Opus 5.5 in Zoo Code
---
 pkgs/by-name/ce/ceph/ceph.nix                 | 25 +++++++-----
 .../patches/0004-qat-autogen-shebang.patch    | 40 +++++++++++++++++++
 pkgs/by-name/ce/ceph/src.nix                  | 16 +++-----
 3 files changed, 60 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/ce/ceph/patches/0004-qat-autogen-shebang.patch

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 03d11f7efc58..278b2ec26ab9 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -166,7 +166,9 @@ stdenv.mkDerivation {
     ceph-python-env
     ceph-python-env.pkgs.python # for the toPythonPath function
     ceph-python-env.pkgs.wrapPython
-    ceph-python-env.pkgs.pip # for rados cython?
+    # `cmake/modules/Distutils.cmake` installs the Cython modules (e.g. `rados`, `rbd`)
+    # with `python -m pip install --no-build-isolation --no-deps`
+    ceph-python-env.pkgs.pip
     which
     (ensureNewerSourcesHook { year = "1980"; })
     # for building docs/man-pages presumably
@@ -242,17 +244,23 @@ stdenv.mkDerivation {
 
   inherit (ceph-python-env) sitePackages;
 
+  # `systemd/CMakeLists.txt` takes the unit dir from `pkg-config` with
+  # `pkg_get_variable()`, which sets a normal variable that shadows the
+  # `SYSTEMD_SYSTEM_UNIT_DIR` cache variable (CMake policy `CMP0126` is `NEW`
+  # since upstream requires CMake >= 3.22), so `-DSYSTEMD_SYSTEM_UNIT_DIR=...` is ignored,
+  # and the units would be installed into systemd's own store path.
+  # Overriding the `pkg-config` variables instead works.
+  env = {
+    PKG_CONFIG_SYSTEMD_SYSTEMD_SYSTEM_UNIT_DIR = "${placeholder "out"}/lib/systemd/system";
+    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
+  };
+
   # Picked up, amongst others, by `wrapPythonPrograms`.
   pythonPath = [
     ceph-python-env
     "${placeholder "out"}/${ceph-python-env.sitePackages}"
   ];
 
-  postPatch = ''
-    # apparently the fix for the messed up shebang was not backported to the then-unreleased 21.2.0
-    sed -i -E '/^#([^!]|$)/d' src/qatlib/autogen.sh src/qatzip/autogen.sh
-  '';
-
   # * `unset AS` because otherwise the Ceph CMake build errors with
   #       configure: error: No modern nasm or yasm found as required. Nasm should be v2.11.01 or later (v2.13 for AVX512) and yasm should be 1.2.0 or later.
   #   because the code at
@@ -294,14 +302,9 @@ stdenv.mkDerivation {
     (lib.cmakeOptionType "path" "CMAKE_INSTALL_DATADIR" "${placeholder "lib"}/lib")
     # avoid grpc conflicts, see https://github.com/protocolbuffers/protobuf/issues/18307#issuecomment-2813940391
     (lib.cmakeBool "CMAKE_FIND_PACKAGE_PREFER_CONFIG" true)
-    (lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true) # remove
 
     (lib.cmakeBool "WITH_CEPHFS_SHELL" true)
     (lib.cmakeBool "WITH_SYSTEMD" withSystemd)
-    # Providing a type with this (as is the case with `lib.cmakeOptionType`) triggers an edge case.
-    # This requires an upstream fix/patch as soon as upstream raises the minimum CMake version to 3.21 or higher.
-    # See also: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4195176699
-    "-DSYSTEMD_SYSTEM_UNIT_DIR=${placeholder "out"}/lib/systemd/system"
     # `WITH_JAEGER` requires `thrift` as a depenedncy (fine), but the build fails with:
     #     CMake Error at src/opentelemetry-cpp-stamp/opentelemetry-cpp-build-Release.cmake:49 (message):
     #     Command failed: 2
diff --git a/pkgs/by-name/ce/ceph/patches/0004-qat-autogen-shebang.patch b/pkgs/by-name/ce/ceph/patches/0004-qat-autogen-shebang.patch
new file mode 100644
index 000000000000..96fdace16ce5
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/patches/0004-qat-autogen-shebang.patch
@@ -0,0 +1,40 @@
+Move the shebang of the vendored qatlib and QATzip `autogen.sh` scripts
+above their license headers.
+
+With the shebang not on the first line, running `./autogen.sh` fails with
+`exec format error`, and `patchShebangs` does not rewrite it.
+
+Fixed upstream in qatlib and QATzip:
+* https://github.com/intel/qatlib/issues/128
+* https://github.com/intel/QATzip/issues/143
+and bumped in Ceph with https://github.com/ceph/ceph/pull/72402
+(backport pending in https://github.com/ceph/ceph/pull/73061).
+
+--- a/src/qatlib/autogen.sh
++++ b/src/qatlib/autogen.sh
+@@ -1,3 +1,4 @@
++#!/bin/sh
+ #################################################################
+ #
+ #   BSD LICENSE
+@@ -33,6 +34,5 @@
+ # 
+ #
+ #################################################################
+-#!/bin/sh
+ 
+ autoreconf -if
+--- a/src/qatzip/autogen.sh
++++ b/src/qatzip/autogen.sh
+@@ -1,3 +1,4 @@
++#!/bin/sh
+ ################################################################
+ #   BSD LICENSE
+ #
+@@ -31,6 +32,5 @@
+ #   OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+ #
+ ################################################################
+-#!/bin/sh
+ mkdir -p m4
+ autoreconf -vif
diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
index fd7029e6772f..90226de6e212 100644
--- a/pkgs/by-name/ce/ceph/src.nix
+++ b/pkgs/by-name/ce/ceph/src.nix
@@ -23,16 +23,6 @@ applyPatches (final: {
       stripLen = 1;
       hash = "sha256-0jn5X4jIdluCufFXWHeO6skMz6XQpliHkC1tPLK6dbk=";
     })
-    # revert the upstream change to the way the directory for systemd units is located
-    # The new way seemingly cannot be overridden, and resolves to the location that *systemd* places its units.
-    # With Nix guarding the access to /nix/store, this fails.
-    # See: https://github.com/ceph/ceph/pull/43993
-    (fetchpatch2 {
-      name = "ceph-systemd-unit-dir.patch";
-      url = "https://github.com/ceph/ceph/pull/43993.diff?full_index=1";
-      hash = "sha256-00jW3Mp9q/Z1/83Dpu2Q7HJqeDQZPZCV8AsNznhUigw=";
-      revert = true;
-    })
     # arrow-cpp 24 dropped the `arrow/util/span.h` header and switched its
     # parquet encryption API from `arrow::util::span` to `std::span`.
     # Must be applied on top of the s3select patch above, which introduces the
@@ -43,5 +33,11 @@ applyPatches (final: {
     ./patches/0001-mgr-python-interpreter.patch
     # allows bin/dbstore-bin to compile without linker errors due to missing expat
     ./patches/0003-dbstore-expat.patch
+    # `./autogen.sh` of the vendored qatlib and QATzip fails with `exec format error`
+    # because the shebang is below the license header.
+    # Fixed upstream; remove when this patch fails to apply.
+    # See: https://tracker.ceph.com/issues/81385
+    # See: https://github.com/ceph/ceph/pull/73061
+    ./patches/0004-qat-autogen-shebang.patch
   ];
 })
