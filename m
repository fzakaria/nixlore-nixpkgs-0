From: "Frank Vasquez" <frank.vasquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clize: fix test_custom_param_help on Python 3.14
Date: Mon, 16 Nov 2026 03:53:36 +0000
Message-ID: <588875.patch.e79d63da3be5@nixpkgs.nixlore.dev>
In-Reply-To: <588875@nixpkgs.nixlore.dev>
References: <588875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588875/commits/e79d63da3be5226c201f6d2f480cbb4cec3292b1
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#586402 dropped the Python 3.14 skip of test_custom_param_help, so
python314Packages.clize has failed since with NameError: name 'a' is
not defined. The test builds its function with sigtools' f() and passes
the annotation's name via locals=, which the lazily evaluated
annotations on 3.14 cannot see. Pass it via globals= instead, which
works on all supported versions and keeps the test running.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/clize/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index 846a9fa39302..e68bd41dae6e 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage (finalAttrs: {
     # the simulated old docutils only ignores the 0.21 wording of these deprecation warnings
     substituteInPlace clize/tests/test_help.py \
       --replace-fail '"message": r".*Option.*\b0\.21\b.*"' '"message": r"The frontend\.Option(Parser)? class .*"'
+
+    # annotations are evaluated lazily on Python 3.14 and cannot see the locals passed to f()
+    substituteInPlace clize/tests/test_help.py \
+      --replace-fail "locals={'a': parser.use_class(named=CustParam, name=\"cust\")})" \
+        "globals={'a': parser.use_class(named=CustParam, name=\"cust\")})"
   '';
 
   nativeCheckInputs = [
