From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vdirsyncer: cleanup
Date: Fri, 29 Aug 2025 12:26:45 +0000
Message-ID: <438244.patch.4e44c62c99b3@nixpkgs.nixlore.dev>
In-Reply-To: <438244@nixpkgs.nixlore.dev>
References: <438244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438244/commits/4e44c62c99b3ad61f0c9e2e9005885526ef63034
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vdirsyncer/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 8687f00e1434..584a6c276cd4 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -32,19 +32,17 @@ buildPythonPackage rec {
   version = "0.20.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-/rGlM1AKlcFP0VVzOhBW/jWRklU9gsB8a6BPy/xAsS0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     atomicwrites
     click
     click-log
@@ -64,7 +62,6 @@ buildPythonPackage rec {
     pytest-asyncio
     trustme
     aioresponses
-    wheel
   ];
 
   preCheck = ''
