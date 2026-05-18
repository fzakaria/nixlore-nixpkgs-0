From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.powerapi: fix build with python 3.14
Date: Mon, 18 May 2026 14:15:37 +0000
Message-ID: <521598.patch.3a1392cd338e@nixpkgs.nixlore.dev>
In-Reply-To: <521598@nixpkgs.nixlore.dev>
References: <521598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521598/commits/3a1392cd338eeb7e5368f6d9dbe3f273b67c7c83
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/powerapi/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/powerapi/default.nix b/pkgs/development/python-modules/powerapi/default.nix
index 5cf9d0aa5104..1edd266975ba 100644
--- a/pkgs/development/python-modules/powerapi/default.nix
+++ b/pkgs/development/python-modules/powerapi/default.nix
@@ -11,6 +11,8 @@
   pytest-cov-stub,
   pytest-timeout,
   pytestCheckHook,
+  pythonAtLeast,
+  pythonOlder,
   pyzmq,
   setproctitle,
   setuptools,
@@ -38,11 +40,14 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    influxdb = [ influxdb-client ];
     kubernetes = [ kubernetes ];
     mongodb = [ pymongo ];
     # opentsdb = [ opentsdb-py ];
     prometheus = [ prometheus-client ];
+  }
+  // lib.optionalAttrs (pythonOlder "3.14") {
+    # influxdb-client depends on reactivex, which is disabled on 3.14
+    influxdb = [ influxdb-client ];
   };
 
   nativeCheckInputs = [
@@ -55,7 +60,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "powerapi" ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  # multiprocessing pickling fails: darwin sandbox + py3.14 weakref change
+  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin || pythonAtLeast "3.14") [
     "test_puller"
     "TestDispatcher"
     "TestK8sProcessor"
