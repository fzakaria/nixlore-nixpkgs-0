From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kyua: 0.13-unstable-2024-01-22 -> 0.15.2
Date: Sat, 28 Nov 2026 04:13:35 +0000
Message-ID: <594449.patch.4cd465a6f8cd@nixpkgs.nixlore.dev>
In-Reply-To: <594449@nixpkgs.nixlore.dev>
References: <594449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594449/commits/4cd465a6f8cda4c627fe946934bd752b38d91ef9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freebsd/kyua/releases/tag/kyua-0.14
https://github.com/freebsd/kyua/releases/tag/kyua-0.14.1
https://github.com/freebsd/kyua/releases/tag/kyua-0.15.0
https://github.com/freebsd/kyua/releases/tag/kyua-0.15.1
https://github.com/freebsd/kyua/releases/tag/kyua-0.15.2
---
 pkgs/by-name/ky/kyua/package.nix | 94 +++++++++++++++-----------------
 1 file changed, 43 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/ky/kyua/package.nix b/pkgs/by-name/ky/kyua/package.nix
index 5bf2a62927ae..3a52876247f1 100644
--- a/pkgs/by-name/ky/kyua/package.nix
+++ b/pkgs/by-name/ky/kyua/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   sqlite,
   unstableGitUpdater,
+  which,
 }:
 
 let
@@ -18,59 +19,44 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kyua";
-  version = "0.13-unstable-2024-01-22"; # Match the commit used in FreeBSD’s port.
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "freebsd";
     repo = "kyua";
-    rev = "c85354e09ad93a902c9e8a701c042c045ec2a5b7";
-    hash = "sha256-fZ0WFgOTj8Gw8IT5O8DnuaNyZscKpg6B94m+l5UoZGc";
+    tag = "kyua-${finalAttrs.version}";
+    hash = "sha256-Q+ciDOrI3AWr8PRUfUaHOn9u/jsTinhtbqEiKyiL3Pg=";
   };
 
   setupHooks = ./kyua-check-hook.sh;
 
-  postPatch = ''
-    # Fix a linking error on Darwin. Embedding an archive in an archive isn’t portable.
-    substituteInPlace cli/Makefile.am.inc \
-      --replace-fail 'libcli_a_LIBADD = libutils.a' "" \
-      --replace-fail 'CLI_LIBS = ' 'CLI_LIBS = libutils.a '
-  ''
-  # These tests fail on Darwin or are unreliable.
-  + lib.optionalString (finalAttrs.doInstallCheck && stdenv.hostPlatform.isDarwin) ''
-    sed -i utils/process/Makefile.am.inc -e '/executor_pid_test/d'
-    substituteInPlace utils/process/Kyuafile \
-      --replace-fail 'atf_test_program{name="executor_pid_test"}' ""
-    substituteInPlace engine/atf_test.cpp \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, test__body_only__crashes);' ""
-    substituteInPlace engine/scheduler_test.cpp \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, integration__stacktrace);' ""
-    substituteInPlace utils/stacktrace_test.cpp \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, unlimit_core_size);' ""
-    substituteInPlace utils/process/isolation_test.cpp \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, isolate_child__enable_core_dumps);' ""
-    substituteInPlace utils/process/operations_test.cpp \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, terminate_self_with__termsig_and_core);' ""
-    substituteInPlace utils/process/status_test.cpp \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, integration__coredump);' ""
-    substituteInPlace integration/cmd_test_test.sh \
-      --replace-fail 'atf_add_test_case premature_exit' ""
-  ''
-  # fchflags and UF_NOUNLINK are not supported on Linux. Other tests also fail.
-  + lib.optionalString (finalAttrs.doInstallCheck && stdenv.hostPlatform.isLinux) ''
-    sed -i utils/process/Makefile.am.inc -e '/executor_pid_test/d'
-    substituteInPlace utils/process/Kyuafile \
-      --replace-fail 'atf_test_program{name="executor_pid_test"}' ""
-    substituteInPlace engine/atf_test.cpp \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, test__body_only__crashes);' ""
-    substituteInPlace utils/stacktrace_test.cpp \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, dump_stacktrace__ok);' "" \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, dump_stacktrace_if_available__append);' "" \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, find_core__found__long);' "" \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, find_core__found__short);' "" \
-      --replace-fail 'ATF_ADD_TEST_CASE(tcs, unlimit_core_size__hard_is_zero);' ""
-    substituteInPlace integration/cmd_test_test.sh \
-      --replace-fail 'atf_add_test_case premature_exit' ""
-  '';
+  postPatch =
+    # These tests fail on Darwin or are unreliable.
+    lib.optionalString (finalAttrs.doInstallCheck && stdenv.hostPlatform.isDarwin) ''
+      substituteInPlace engine/atf_test.cpp \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, test__body_only__crashes);' ""
+      substituteInPlace engine/googletest_test.cpp \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, test__body_only__crashes);' ""
+      substituteInPlace engine/scheduler_test.cpp \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, integration__stacktrace);' ""
+      substituteInPlace utils/stacktrace_test.cpp \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, unlimit_core_size);' ""
+      substituteInPlace utils/process/isolation_test.cpp \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, isolate_child__enable_core_dumps);' ""
+      substituteInPlace utils/process/operations_test.cpp \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, terminate_self_with__termsig_and_core);' ""
+      substituteInPlace utils/process/status_test.cpp \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, integration__coredump);' ""
+    ''
+    # Several stacktrace tests fail on Linux.
+    + lib.optionalString (finalAttrs.doInstallCheck && stdenv.hostPlatform.isLinux) ''
+      substituteInPlace utils/stacktrace_test.cpp \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, dump_stacktrace__ok);' "" \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, dump_stacktrace_if_available__append);' "" \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, find_core__found__long);' "" \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, find_core__found__short);' "" \
+        --replace-fail 'ATF_ADD_TEST_CASE(tcs, unlimit_core_size__hard_is_zero);' ""
+    '';
 
   strictDeps = true;
 
@@ -85,21 +71,27 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  enableParallelBuilding = true;
-
-  makeFlags = [
-    # Kyua isn’t compatible with C++17, which is the default on current clang and GCC.
-    "CXXFLAGS=-std=c++11"
+  configureFlags = lib.optionals finalAttrs.finalPackage.doInstallCheck [
+    (lib.enableFeature true "atf")
   ];
 
+  enableParallelBuilding = true;
+
   doInstallCheck = true;
 
   installCheckInputs = [ atf' ];
-  nativeInstallCheckInputs = [ sqlite ];
+  nativeInstallCheckInputs = [
+    sqlite
+    which
+  ];
 
+  # Kyua expects to run the installed tests. Run them as part of check phase then delete them to avoid creating
+  # references to the ATF package used to bootstrap Kyua.
   installCheckPhase = ''
     runHook preInstallCheck
+    cd $out/tests/kyua
     HOME=$TMPDIR PATH=$out/bin:$PATH kyua test
+    rm -rf $out/tests/kyua
     runHook postInstallCheck
   '';
 
