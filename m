From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qasync: don't propagate pyqt5, use pyqt6 for checks
Date: Tue, 10 Mar 2026 03:25:27 +0000
Message-ID: <498437.patch.918a7654f24e@nixpkgs.nixlore.dev>
In-Reply-To: <498437@nixpkgs.nixlore.dev>
References: <498437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498437/commits/918a7654f24e8fc9ba148de090f882ecb1ade883
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qasync/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index 5ef1ad8242de..c1b317c445e2 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyqt5,
+  pyqt6,
   pytestCheckHook,
   uv-build,
 }:
@@ -27,9 +27,10 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
-  dependencies = [ pyqt5 ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyqt6
+  ];
 
   pythonImportsCheck = [ "qasync" ];
 
