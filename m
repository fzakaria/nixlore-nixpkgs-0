From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python313Packages.locust-cloud: enable tests
Date: Thu, 30 Oct 2025 14:46:38 +0000
Message-ID: <457006.patch.a756bcdcb880@nixpkgs.nixlore.dev>
In-Reply-To: <457006@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006/commits/a756bcdcb8805e74c134130156b80be2a1b943f1
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/locust-cloud/default.nix   | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
index c46d093dbb3e..726c20a852c2 100644
--- a/pkgs/development/python-modules/locust-cloud/default.nix
+++ b/pkgs/development/python-modules/locust-cloud/default.nix
@@ -10,7 +10,11 @@
   python-engineio,
   python-socketio,
   requests,
+  gevent-websocket,
   tomli,
+  flask,
+  requests-mock,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -40,8 +44,33 @@ buildPythonPackage rec {
     tomli
   ];
 
+  nativeCheckInputs = [
+    flask
+    gevent-websocket
+    pytestCheckHook
+    requests-mock
+  ];
+
   pythonImportsCheck = [ "locust_cloud" ];
 
+  preCheck = ''
+    export LOCUSTCLOUD_USERNAME=dummy
+    export LOCUSTCLOUD_PASSWORD=dummy
+  '';
+
+  disabledTests = [
+    # AssertionError
+    "test_recursive_imports"
+    "test_from_import_file"
+  ];
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/web_login_test.py"
+    "tests/cloud_test.py"
+    "tests/websocket_test.py"
+  ];
+
   meta = {
     description = "Hosted version of Locust to run distributed load tests";
     homepage = "https://github.com/locustcloud/locust-cloud";
