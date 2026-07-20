From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plumbum: 1.10.0 -> 2.0.1
Date: Mon, 20 Jul 2026 10:48:43 +0000
Message-ID: <543807.patch.c99419b3ff82@nixpkgs.nixlore.dev>
In-Reply-To: <543807@nixpkgs.nixlore.dev>
References: <543807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543807/commits/c99419b3ff82019ea2045ff19521ed7c13d3f51a
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to the latest version 2.0.1 (released Jun 8, 2026).

- New runtime dependency: typing-extensions for Python < 3.13.
- New test dependencies.
- Enabled most tests.
- Adopt module.

Assisted-by: OpenCode + DeepSeek v4 Flash
---
 .../python-modules/plumbum/default.nix        | 33 ++++++++++---------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
index ce34c484568f..4b08a851a397 100644
--- a/pkgs/development/python-modules/plumbum/default.nix
+++ b/pkgs/development/python-modules/plumbum/default.nix
@@ -4,24 +4,29 @@
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
+  mount,
+  openssh,
   paramiko,
+  ps,
   psutil,
+  pytest-asyncio,
   pytest-cov-stub,
   pytest-mock,
   pytest-timeout,
   pytestCheckHook,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "plumbum";
-  version = "1.10.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomerfiliba";
     repo = "plumbum";
     tag = "v${version}";
-    hash = "sha256-ca9avbBJnMecuKljIrx3mYIGA50QXmhC/LP3hM9Uvcs=";
+    hash = "sha256-XwsEcAHvVhWQG5trznOvkfP8Al7kfMGSG2wR0sXY+eI=";
   };
 
   build-system = [
@@ -29,12 +34,20 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
+  dependencies = [
+    typing-extensions
+  ];
+
   optional-dependencies = {
     ssh = [ paramiko ];
   };
 
   nativeCheckInputs = [
+    mount
+    openssh
+    ps
     psutil
+    pytest-asyncio
     pytest-cov-stub
     pytest-mock
     pytest-timeout
@@ -46,19 +59,9 @@ buildPythonPackage rec {
     export HOME=$TMP
   '';
 
-  disabledTests = [
+  pytestFlags = [
     # broken in nix env
-    "test_change_env"
-    "test_dictlike"
-    "test_local"
-    # incompatible with pytest 7
-    "test_incorrect_login"
-  ];
-
-  disabledTestPaths = [
-    # incompatible with pytest7
-    # https://github.com/tomerfiliba/plumbum/issues/594
-    "tests/test_remote.py"
+    "--deselect=tests/test_local.py::TestLocalMachine::test_local"
   ];
 
   meta = {
@@ -66,6 +69,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/tomerfiliba/plumbum/releases/tag/v${version}";
     homepage = "https://github.com/tomerfiliba/plumbum";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ yajo ];
   };
 }
