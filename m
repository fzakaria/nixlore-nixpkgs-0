From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.pystemd: fix build
Date: Sun, 31 Aug 2025 14:21:32 +0000
Message-ID: <438924.patch.bda800cd77c3@nixpkgs.nixlore.dev>
In-Reply-To: <438924@nixpkgs.nixlore.dev>
References: <438924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438924/commits/bda800cd77c3f08ad7feb3cdeead5f8e0590cf94
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pystemd/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pystemd/default.nix b/pkgs/development/python-modules/pystemd/default.nix
index f3847e030065..c580b0dedc3e 100644
--- a/pkgs/development/python-modules/pystemd/default.nix
+++ b/pkgs/development/python-modules/pystemd/default.nix
@@ -6,8 +6,7 @@
   systemd,
   lxml,
   psutil,
-  pytest,
-  mock,
+  pytestCheckHook,
   pkg-config,
   cython,
 }:
@@ -44,17 +43,18 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    mock
-    pytest
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    # pytestCheckHook doesn't work
-    pytest tests
-    runHook postCheck
+  # Having the source root in `sys.path` causes import issues
+  preCheck = ''
+    cd tests
   '';
 
+  disabledTestPaths = [
+    "test_version.py" # Requires cstq which is not in nixpkgs
+  ];
+
   pythonImportsCheck = [ "pystemd" ];
 
   meta = {
