From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/40] python3Packages.oslo-concurrency: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:08 +0000
Message-ID: <549305.patch.89f16bc55c41@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/89f16bc55c41e4124dbbe8192ef18f57504afb98
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oslo-concurrency/default.nix              | 55 ++++++++-----------
 1 file changed, 23 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-concurrency/default.nix b/pkgs/development/python-modules/oslo-concurrency/default.nix
index 423311203092..494fb5c16140 100644
--- a/pkgs/development/python-modules/oslo-concurrency/default.nix
+++ b/pkgs/development/python-modules/oslo-concurrency/default.nix
@@ -18,8 +18,7 @@
   pythonAtLeast,
   setuptools,
   stdenv,
-  stestr,
-  writeText,
+  stestrCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -63,39 +62,31 @@ buildPythonPackage rec {
     fixtures
     libredirect.hook
     oslotest
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase =
-    let
-      disabledTests = [
-        "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn"
-        "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn_n"
-        "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_lock_with_spawn"
-        "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_lock_with_spawn_n"
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        "oslo_concurrency.tests.unit.test_lockutils.FileBasedLockingTestCase.test_interprocess_nonblocking_external_lock"
-        "oslo_concurrency.tests.unit.test_lockutils.LockTestCase.test_lock_externally"
-        "oslo_concurrency.tests.unit.test_lockutils.LockTestCase.test_lock_externally_lock_dir_not_exist"
-        "oslo_concurrency.tests.unit.test_processutils.PrlimitTestCase.test_stack_size"
-      ]
-      ++ lib.optionals (pythonAtLeast "3.14") [
-        # Disable test incompatible with Python 3.14+
-        # See proposed change upstream: https://review.opendev.org/c/openstack/oslo.concurrency/+/971765
-        "oslo_concurrency.tests.unit.test_lockutils"
-      ];
-    in
-    ''
-      runHook preCheck
-
-      echo "nameserver 127.0.0.1" > resolv.conf
-      export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
-
-      stestr run -e <(echo "${lib.concatStringsSep "\n" disabledTests}")
+  preCheck = ''
+    echo "nameserver 127.0.0.1" > resolv.conf
+    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
+  '';
 
-      runHook postCheck
-    '';
+  disabledTestsRegex = [
+    "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn"
+    "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn_n"
+    "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_lock_with_spawn"
+    "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_lock_with_spawn_n"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "oslo_concurrency.tests.unit.test_lockutils.FileBasedLockingTestCase.test_interprocess_nonblocking_external_lock"
+    "oslo_concurrency.tests.unit.test_lockutils.LockTestCase.test_lock_externally"
+    "oslo_concurrency.tests.unit.test_lockutils.LockTestCase.test_lock_externally_lock_dir_not_exist"
+    "oslo_concurrency.tests.unit.test_processutils.PrlimitTestCase.test_stack_size"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # Disable test incompatible with Python 3.14+
+    # See proposed change upstream: https://review.opendev.org/c/openstack/oslo.concurrency/+/971765
+    "oslo_concurrency.tests.unit.test_lockutils"
+  ];
 
   pythonImportsCheck = [ "oslo_concurrency" ];
 
