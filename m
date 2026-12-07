From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.canopen: disable flaky timing tests
Date: Mon, 07 Dec 2026 23:47:11 +0000
Message-ID: <599009.patch.dd529e0ccfab@nixpkgs.nixlore.dev>
In-Reply-To: <599009@nixpkgs.nixlore.dev>
References: <599009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599009/commits/dd529e0ccfab24a55dee27efadc1e2fa57ce2af1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests use 10-50 ms threading.Timer delays, or a 10 ms SDO
RESPONSE_TIMEOUT, against waits of 0.1 s or less. When the builder is
under CPU load, they fail at random.

With pytest pinned to one core (taskset -c 0, nice 10) and
stress-ng --cpu 96 on 24 cores, 15 of 100 runs failed, always in these
tests:

  test_nmt_master_on_heartbeat (subtests)     8
  test_emcy_consumer_wait                     4
  test_nmt_master_wait_for_bootup             3
  test_nmt_master_on_heartbeat_initialising   1
  test_nmt_master_on_heartbeat_unknown_state  1
  test_sdo_block_upload_retransmit            1

Without load, 10 of 10 runs passed. There is no upstream release after
2.4.1, and the tests on upstream master use the same timing.

nix-community/zephyr-nix disables all canopen tests for this reason.
This change lets downstream users keep the rest of the suite.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 8e9e542910baf40103e5365b2c65ea5651bb17fc)
---
 pkgs/development/python-modules/canopen/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/canopen/default.nix b/pkgs/development/python-modules/canopen/default.nix
index e10f251b20dc..7c4ac390486d 100644
--- a/pkgs/development/python-modules/canopen/default.nix
+++ b/pkgs/development/python-modules/canopen/default.nix
@@ -30,6 +30,17 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # Timing-sensitive: 10-50 ms threading.Timer or SDO response timeouts
+    # race against short waits and fail at random on loaded builders
+    "test_emcy_consumer_wait"
+    "test_nmt_master_on_heartbeat"
+    "test_nmt_master_on_heartbeat_initialising"
+    "test_nmt_master_on_heartbeat_unknown_state"
+    "test_nmt_master_wait_for_bootup"
+    "test_sdo_block_upload_retransmit"
+  ];
+
   pythonImportsCheck = [ "canopen" ];
 
   meta = {
