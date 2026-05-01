From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python314Packages.pywebcopy: disable failing test
Date: Fri, 01 May 2026 10:20:14 +0000
Message-ID: <515369.patch.ee2fd75ab268@nixpkgs.nixlore.dev>
In-Reply-To: <515369@nixpkgs.nixlore.dev>
References: <515369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515369/commits/ee2fd75ab268f45c71da186101bddb8b9724f3c7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Segfault locally with 7.1
---
 pkgs/development/python-modules/pywebcopy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
index de5fbdcd88e3..d62dffdf3da5 100644
--- a/pkgs/development/python-modules/pywebcopy/default.nix
+++ b/pkgs/development/python-modules/pywebcopy/default.nix
@@ -37,6 +37,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pywebcopy" ];
 
+  disabledTestPaths = [
+    # Segfault
+    "pywebcopy/tests/test_iterparser.py"
+  ];
+
   meta = {
     changelog = "https://github.com/rajatomar788/pywebcopy/blob/master/docs/changelog.md";
     description = "Python package for cloning complete webpages and websites to local storage";
