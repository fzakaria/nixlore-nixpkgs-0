From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cocotb: 2.0.1 -> 2.1.0
Date: Tue, 27 Oct 2026 10:21:49 +0000
Message-ID: <579613.patch.5e3358e5cbb1@nixpkgs.nixlore.dev>
In-Reply-To: <579613@nixpkgs.nixlore.dev>
References: <579613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579613/commits/5e3358e5cbb1fd63a21809d03f47ebc5cdff5456
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Python 3.14 support, so drop the disabled = pythonAtLeast "3.14"
guard. pytest is now a required runtime dependency (not just for
tests), and exceptiongroup is needed on Python < 3.11.

Disable test_ipython_support_interactive: it needs a real
interactive IPython/pty session, which doesn't work in the build
sandbox.

Assisted-by: Claude Code (Claude Sonnet 5, claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 .../python-modules/cocotb/default.nix         | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index c5fb1a3df803..2fdefbae053c 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -1,13 +1,16 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
+  pythonOlder,
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
   python,
   cocotb-bus,
   find-libpython,
+  exceptiongroup,
+  pexpect,
+  pytest,
   pytestCheckHook,
   swig,
   iverilog,
@@ -17,26 +20,25 @@
 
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
 
   buildInputs = [ setuptools ];
-  propagatedBuildInputs = [ find-libpython ];
+  propagatedBuildInputs = [
+    find-libpython
+    pytest
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [ exceptiongroup ];
 
   postPatch = ''
     patchShebangs bin/*.py
@@ -65,10 +67,13 @@ buildPythonPackage rec {
     # https://github.com/cocotb/cocotb/commit/425e1edb8e7133f4a891f2f87552aa2748cd8d2c#diff-4df986cbc2b1a3f22172caea94f959d8fcb4a128105979e6e99c68139469960cL33
     "test_cocotb"
     "test_cocotb_parallel"
+    # needs a real interactive IPython session/pty, doesn't work in the build sandbox
+    "test_ipython_support_interactive"
   ];
 
   nativeCheckInputs = [
     cocotb-bus
+    pexpect
     pytestCheckHook
     swig
     iverilog
