From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: enable tests
Date: Thu, 18 Jun 2026 01:17:40 +0000
Message-ID: <532841.patch.2e1d7858c20d@nixpkgs.nixlore.dev>
In-Reply-To: <532841@nixpkgs.nixlore.dev>
References: <532841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532841/commits/2e1d7858c20d36e1d4f2756ac2050afa3939ef13
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/ceph.nix                 | 22 ++++++++++-
 .../patches/skip-unsandboxable-tests.patch    | 39 +++++++++++++++++++
 pkgs/by-name/ce/ceph/src.nix                  |  1 +
 3 files changed, 60 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ce/ceph/patches/skip-unsandboxable-tests.patch

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index f5f4867a2365..912d1cd75fa6 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -94,6 +94,11 @@
   libxfs,
   liburing,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+
+  # Test Dependencies
+  net-tools,
+
+  enableTests ? true,
 }:
 
 # We must have one crypto library
@@ -306,7 +311,7 @@ stdenv.mkDerivation {
     # So it's probably not worth trying to fix that for this Ceph version,
     # and instead just disable Ceph's Jaeger support.
     (lib.cmakeBool "WITH_JAEGER" false)
-    (lib.cmakeBool "WITH_TESTS" false)
+    (lib.cmakeBool "WITH_TESTS" enableTests)
 
     # Use our own libraries, where possible
     (lib.cmakeBool "WITH_SYSTEM_ARROW" true) # Only used if other options enable Arrow support.
@@ -379,7 +384,20 @@ stdenv.mkDerivation {
     "man"
   ];
 
-  doCheck = false; # uses pip to install things from the internet
+  nativeCheckInputs = [
+    net-tools # for unittest_hostname
+  ];
+
+  doCheck = enableTests;
+
+  # The CMake setup hook enables parallel building at runtime, but it does not
+  # enable parallel *checking*. Without this, the generic `checkPhase` runs
+  # `make check` without `-j`, and since Ceph's `check` target first builds the
+  # `tests` target (compiling every test executable), the test compilation ends
+  # up single-threaded. Setting this at the Nix level ensures `enableParallelChecking`
+  # is exported (see pkgs/stdenv/generic/make-derivation.nix), so `checkPhase`
+  # compiles the tests with `-j$NIX_BUILD_CORES`.
+  enableParallelBuilding = true;
 
   # Takes 7+h to build with 2 cores.
   requiredSystemFeatures = [ "big-parallel" ];
diff --git a/pkgs/by-name/ce/ceph/patches/skip-unsandboxable-tests.patch b/pkgs/by-name/ce/ceph/patches/skip-unsandboxable-tests.patch
new file mode 100644
index 000000000000..e780454f3e97
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/patches/skip-unsandboxable-tests.patch
@@ -0,0 +1,39 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 46a0efc680d..28076431d58 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -860,9 +860,18 @@ add_custom_target(tests
+   COMMENT "Building tests")
+ enable_testing()
+ set(CMAKE_CTEST_COMMAND ctest)
++# The following tests cannot run in a network- and privilege-isolated build
++# sandbox (e.g. nix): the run-tox-*/*-venv-for-* and run-cli-tests targets need
++# to pip-install from PyPI / clone from GitHub; unittest_mon_monmap performs DNS
++# resolution; and unittest_rgw_posix_driver requires user extended attributes on
++# the filesystem. Exclude them by name so `make check` stays green in the sandbox.
++# VERBATIM is required so the '|' regex characters are passed to ctest as a
++# single argument rather than being interpreted as shell pipes.
+ add_custom_target(check
+-  COMMAND ${CMAKE_CTEST_COMMAND}
+-  DEPENDS tests)
++  COMMAND ${CMAKE_CTEST_COMMAND} --output-on-failure
++    -E "run-tox-|-venv-for-|run-cli-tests|unittest_mon_monmap|unittest_rgw_posix_driver"
++  DEPENDS tests
++  VERBATIM)
+ 
+ option(WITH_SYSTEMD "build with systemd support" ON)
+ 
+diff --git a/src/test/run-rbd-unit-tests.sh b/src/test/run-rbd-unit-tests.sh
+index af33e058347..8840fd56e66 100755
+--- a/src/test/run-rbd-unit-tests.sh
++++ b/src/test/run-rbd-unit-tests.sh
+@@ -14,6 +14,9 @@ GTEST_FILTER+=":TestLibRBD.QuiesceWatchError"
+ GTEST_FILTER+=":TestLibRBD.ConcurrentOperations"
+ # https://tracker.ceph.com/issues/70847
+ GTEST_FILTER+=":TestMigration.Stress*"
++# requires a working DNS resolver (expects EAI_NONAME); fails in network-isolated
++# build sandboxes (e.g. nix) where resolution yields EAI_AGAIN instead
++GTEST_FILTER+=":TestMockMigrationHttpClient.OpenResolveFail"
+ 
+ # exclude tests that are prone to sporadic failures
+ export GTEST_FILTER
diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
index da49dc1f4ae7..c6b95ac7107d 100644
--- a/pkgs/by-name/ce/ceph/src.nix
+++ b/pkgs/by-name/ce/ceph/src.nix
@@ -26,5 +26,6 @@ applyPatches (final: {
     # fixes issues when python3 is not on the PATH
     # See: https://github.com/ceph/ceph/pull/67904
     ./patches/0001-mgr-python-interpreter.patch
+    ./patches/skip-unsandboxable-tests.patch
   ];
 })
