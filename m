From: =?utf-8?q?Le=C3=B3n_Bohn?= <bohn@lics.rwth-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.paho-mqtt: rerun flaky tests
Date: Thu, 23 Jul 2026 08:05:27 +0000
Message-ID: <544803.patch.f2a22c2bd91c@nixpkgs.nixlore.dev>
In-Reply-To: <544803@nixpkgs.nixlore.dev>
References: <544803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544803/commits/f2a22c2bd91cb9da99f1dc3b17eee13ecfce21f4
X-GitHub-Login: leonbohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During testing, MQTT clients are spawned as subprocesses and then
stopped via SIGINT. Whether or not the SIGINT signal arrives before or
after the client has completed the initial setup and reached its
`loop_forever()` or `wait_for_keyboard_input()` call is
timing-dependent. This limitaiton is known by the upstream developers
(as witnessed by the comment in the custom implementation of
`wait_for_keyboard_interrupt`). As a consequence, people are getting
failures during teardown for different tests depending on the machine as
the timing is slightly different, see
https://github.com/NixOS/nixpkgs/issues/542586.

Fixing via a static set of disabled tests seems to not be the right
approach. This PR instead uses pytest-rerunfailures to allow multiple
retries which (hopefully) makes failures much more unlikely. This may
increase the runtime of checkPhase, but for me it reliably prevents the
test from failing.

Assisted-by: Claude Sonnet 5
---
 pkgs/development/python-modules/paho-mqtt/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/paho-mqtt/default.nix b/pkgs/development/python-modules/paho-mqtt/default.nix
index d54bc7dd25ac..c936eae6e2fc 100644
--- a/pkgs/development/python-modules/paho-mqtt/default.nix
+++ b/pkgs/development/python-modules/paho-mqtt/default.nix
@@ -6,6 +6,7 @@
   hatchling,
   openssl,
   pytestCheckHook,
+  pytest-rerunfailures,
   writableTmpDirAsHomeHook,
 }:
 
@@ -44,6 +45,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     openssl
     pytestCheckHook
+    pytest-rerunfailures
     writableTmpDirAsHomeHook
   ];
 
@@ -58,6 +60,11 @@ buildPythonPackage rec {
     export PYTHONPATH=".:$PYTHONPATH"
   '';
 
+  pytestFlags = [
+    "--reruns=3"
+    "--reruns-delay=1"
+  ];
+
   disabledTests = [
     # Fails during teardown
     # RuntimeError: Client 01-zero-length-clientid.py exited with code None, expected 0
