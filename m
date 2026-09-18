From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: 6.28.0 -> 6.29.1
Date: Fri, 18 Sep 2026 11:06:23 +0000
Message-ID: <564553.patch.2442f0426226@nixpkgs.nixlore.dev>
In-Reply-To: <564553@nixpkgs.nixlore.dev>
References: <564553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564553/commits/2442f042622670a55c341c47510d4cab0abc7740
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codechecker/package.nix | 26 +++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index 371c6b048095..127512136155 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -16,7 +16,7 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "codechecker";
-  version = "6.28.0";
+  version = "6.29.1";
   pyproject = true;
 
   strictDeps = true;
@@ -24,7 +24,7 @@ python3Packages.buildPythonApplication rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wxV+/hzsk7RrzWTXNz5HyweYdFFI1upNS508QRPCefo=";
+    hash = "sha256-0D8eO+UumjZXh/t00IUcBLtUUwXJINbFaUG+svkOScQ=";
   };
 
   build-system = with python3Packages; [
@@ -32,23 +32,25 @@ python3Packages.buildPythonApplication rec {
   ];
 
   dependencies = with python3Packages; [
-    alembic
-    argcomplete
-    authlib
-    distutils # required in python312 to call subcommands (see https://github.com/Ericsson/codechecker/issues/4350)
     lxml
+    thrift
+    sqlalchemy
+    prettytable
     multiprocess
-    portalocker
+    gitpython
+    types-pyyaml
+    alembic
     psutil
+    requests
+    types-setuptools
     semver
-    sqlalchemy
-    thrift
-    gitpython
     pyyaml
-    requests
-    types-pyyaml
     sarif-tools
+    argcomplete
     types-psutil
+    types-lxml
+    authlib
+    portalocker
   ];
 
   pythonRelaxDeps = true;
