From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-instrumentation-system-metrics: disable broken tests from unittest/mock
Date: Fri, 13 Nov 2026 00:30:58 +0000
Message-ID: <587444.patch.2baf83500fec@nixpkgs.nixlore.dev>
In-Reply-To: <587444@nixpkgs.nixlore.dev>
References: <587444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587444/commits/2baf83500fecdbbfc9c2962b781765fb7830d09c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                                       | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
index 1dbb8482f801..2afc92edebf6 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
@@ -1,6 +1,7 @@
 {
+  lib,
+  stdenv,
   buildPythonPackage,
-  pythonOlder,
   hatchling,
   opentelemetry-instrumentation,
   opentelemetry-api,
@@ -29,6 +30,14 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # AttributeError: <class 'psutil.Process'> does not have the attribute 'io_counters'
+    # in unittest/mock.py causes some measurements to abort unexpectedly
+    "test_process_disk_io"
+    "test_process_metrics_instrument"
+    "test_system_metrics_instrument"
+  ];
+
   pythonImportsCheck = [ "opentelemetry.instrumentation.system_metrics" ];
 
   meta = opentelemetry-instrumentation.meta // {
