From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cocotb: 2.0.1 -> 2.1.0
Date: Mon, 26 Oct 2026 11:48:23 +0000
Message-ID: <579191.patch.be6c55f1fa55@nixpkgs.nixlore.dev>
In-Reply-To: <579191@nixpkgs.nixlore.dev>
References: <579191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579191/commits/be6c55f1fa55daf77db4570af5e366a59517d54b
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cocotb/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index c5fb1a3df803..a89501f1b8ff 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -1,13 +1,14 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
   python,
   cocotb-bus,
   find-libpython,
+  ipython,
+  pexpect,
   pytestCheckHook,
   swig,
   iverilog,
@@ -17,20 +18,15 @@
 
 buildPythonPackage rec {
   pname = "cocotb";
-  version = "2.0.1";
+  version = "2.1.0";
   format = "setuptools";
 
-  # RuntimeError: cocotb 2.0.1 only supports a maximum Python version of 3.13.
-  # You can suppress this error by defining the environment variable COCOTB_IGNORE_PYTHON_REQUIRES
-  # There is no guarantee this will work and no support will be provided.
-  disabled = pythonAtLeast "3.14";
-
   # pypi source doesn't include tests
   src = fetchFromGitHub {
     owner = "cocotb";
     repo = "cocotb";
     tag = "v${version}";
-    hash = "sha256-LXQNqFlvP+WBaDGWPs5+BXBtW2dhDu+v+7lR/AMG21M=";
+    hash = "sha256-MND6d+5ymlGT597kt6rWN9ylmoGvexIylzsgjY0NRe8=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
@@ -69,6 +65,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     cocotb-bus
+    ipython
+    pexpect
     pytestCheckHook
     swig
     iverilog
