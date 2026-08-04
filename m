From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] python3Packages.oslo-utils: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:04 +0000
Message-ID: <549305.patch.d0353e9d038a@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/d0353e9d038a78a0049e34c4f5a3005a93e3d8e0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-utils/default.nix     | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
index 394e09dfd316..69a859300793 100644
--- a/pkgs/development/python-modules/oslo-utils/default.nix
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -29,7 +29,7 @@
   pyyaml,
   qemu-utils,
   stdenv,
-  stestr,
+  stestrCheckHook,
   testscenarios,
   tzdata,
 }:
@@ -83,25 +83,24 @@ buildPythonPackage (finalAttrs: {
     oslotest
     pyyaml
     qemu-utils
-    stestr
+    stestrCheckHook
     testscenarios
     tzdata
   ];
 
-  # disabled tests:
-  # https://bugs.launchpad.net/oslo.utils/+bug/2054134
-  # netaddr default behaviour changed to be stricter
-  checkPhase = ''
+  preCheck = ''
     echo "nameserver 127.0.0.1" > resolv.conf
     export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
-
-    stestr run -e <(echo "
-      oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ip
-      oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ipv4
-      oslo_utils.tests.test_eventletutils.EventletUtilsTest.test_event_set_clear_timeout
-    ")
   '';
 
+  disabledTests = [
+    # https://bugs.launchpad.net/oslo.utils/+bug/2054134
+    # netaddr default behaviour changed to be stricter
+    "oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ip"
+    "oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ipv4"
+    "oslo_utils.tests.test_eventletutils.EventletUtilsTest.test_event_set_clear_timeout"
+  ];
+
   pythonImportsCheck = [ "oslo_utils" ];
 
   meta = {
