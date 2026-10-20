From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glean-parser: Fix build
Date: Tue, 20 Oct 2026 22:55:19 +0000
Message-ID: <576586.patch.5aa947528e1c@nixpkgs.nixlore.dev>
In-Reply-To: <576586@nixpkgs.nixlore.dev>
References: <576586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576586/commits/5aa947528e1c3e8ec8c167ddb359e28dc7d6e1e4
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 .../python-modules/glean-parser/default.nix         | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
index b9595f4a236e..7322ef8bb777 100644
--- a/pkgs/development/python-modules/glean-parser/default.nix
+++ b/pkgs/development/python-modules/glean-parser/default.nix
@@ -44,12 +44,13 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
-  disabledTests = [
-    # Network access
-    "test_validate_ping"
-    "test_logging"
-    # Fails since yamllint 1.27.x
-    "test_yaml_lint"
+  disabledTestPaths = [
+    # https://github.com/mozilla/glean_parser/pull/863
+    "tests/test_metrics.py::test_expires"
+    # https://github.com/mozilla/glean_parser/pull/872
+    "tests/test_parser.py::test_expire_epoch_can_be_overriden"
+    # https://github.com/mozilla/glean_parser/pull/873
+    "tests/test_python_server.py::test_logging"
   ];
 
   pythonImportsCheck = [ "glean_parser" ];
