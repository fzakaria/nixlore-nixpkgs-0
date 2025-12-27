From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: Use pytest assertion rewriting
Date: Sat, 27 Dec 2025 18:39:23 +0000
Message-ID: <474613.patch.525ee60b1928@nixpkgs.nixlore.dev>
In-Reply-To: <474613@nixpkgs.nixlore.dev>
References: <474613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474613/commits/525ee60b1928c199c6ed38a768bb1bcffff3bba7
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This switches NixOS tests to use pytest's assertion rewriting mechanism,
so that we get more useful information from failures.

For example when forging a random test (adm-sev.nix) that uses
assertions to fail instead, without assertion rewriting the error looks
like this:

!!! Test "Check default settings" failed with error: ""

With assertion rewritiing it looks like this:

!!! Test "Check default settings" failed with error: "assert 'sev::' in 'root:x:0:\nwheel:x:1:\nkmem:x:2:\ntty:x:3:\nmessagebus:x:4:\ndisk:x:6:\naudio:x:17:\nfloppy:x:18:\nuucp:x:19:\nlp:x:2...xbld28,nixbld29,nixbld3,nixbld30,nixbld31,nixbld32,nixbld4,nixbld5,nixbld6,nixbld7,nixbld8,nixbld9\nnogroup:x:65534:\n'"

So you actually know what's going on and don't need to litter your code
with things like 'assert <foo>, "some context here"'.

I did this mainly because I like to write a lot of tests in my
deployments and do all the pytest assertion rewriting dance downstream,
but I thought it would be a good idea to actually have this available
for all NixOS tests.

The reason why I hesitated so far was that it relies on internal code of
pytest, but given that I already use this for the systemd-confinement
tests since almost two years and in my deployments for even longer
(around 4 years), I'd consider this to be a very minor maintenance
burden.

In addition to that, if we someday don't have or want to maintain this
part of the code anymore, we can simply drop it and all we get are less
useful assertions.

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/lib/test-driver/default.nix               |  2 ++
 nixos/lib/test-driver/src/test_driver/driver.py | 13 ++++++++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index ed8eb2c8c771..c78694686dfc 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -12,6 +12,7 @@
   python,
   ruff,
   remote-pdb,
+  pytest,
 
   netpbm,
   nixosTests,
@@ -43,6 +44,7 @@ buildPythonApplication {
     junit-xml
     ptpython
     remote-pdb
+    pytest
   ]
   ++ extraPythonPackages python.pkgs;
 
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 361bb1c2a93d..f08278a123b9 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -1,3 +1,4 @@
+import ast
 import os
 import re
 import signal
@@ -11,6 +12,7 @@ from pathlib import Path
 from typing import Any
 from unittest import TestCase
 
+from _pytest.assertion.rewrite import rewrite_asserts  # type: ignore
 from colorama import Style
 
 from test_driver.debug import DebugAbstract, DebugNop
@@ -200,8 +202,17 @@ class Driver:
         """Run the test script"""
         with self.logger.nested("run the VM test script"):
             symbols = self.test_symbols()  # call eagerly
+
+            # This makes sure that assertions in the test script are printed
+            # using pytest's asssertions, which include useful information
+            # about what went wrong.
+            filename = "testScript"
+            tree = ast.parse(self.tests, filename)
+            rewrite_asserts(tree, self.tests.encode(), filename)
+            compiled = compile(tree, filename, "exec", dont_inherit=True)
+
             try:
-                exec(self.tests, symbols, None)
+                exec(compiled, symbols, None)
             except MachineError:
                 for line in traceback.format_exc().splitlines():
                     self.logger.log_test_error(line)
