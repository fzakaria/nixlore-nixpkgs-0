From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.ax-platform: 1.0.0 -> 1.1.2
Date: Sat, 04 Oct 2025 14:59:09 +0000
Message-ID: <448555.patch.73e045c99a45@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/73e045c99a45d5f53bb1cfbce372299cab03c1da
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/ax/compare/1.0.0...1.1.2

Changelog: https://github.com/facebook/Ax/releases/tag/1.1.2
---
 .../development/python-modules/ax-platform/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index 771c02cb87d8..ca6562db40ca 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "ax-platform";
-  version = "1.0.0";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "ax";
     tag = version;
-    hash = "sha256-DFsV1w6J7bTZNUq9OYExDvfc7IfTcthGKAnRMNujRKI=";
+    hash = "sha256-DHB/BcD913gano5N7dlAbB+Tfg1dMTRP3AR1HwJjkLg=";
   };
 
   env.ALLOW_BOTORCH_LATEST = "1";
@@ -57,11 +57,11 @@ buildPythonPackage rec {
     scikit-learn
     scipy
     sympy
-  ];
+  ]
+  ++ botorch.optional-dependencies.pymoo;
 
   nativeCheckInputs = [
     pyfakefs
-    # pytest-xdist
     pytestCheckHook
     sqlalchemy
     tabulate
@@ -74,7 +74,7 @@ buildPythonPackage rec {
     # broken with sqlalchemy 2
     "ax/core/tests/test_experiment.py"
     "ax/service/tests/test_ax_client.py"
-    "ax/service/tests/test_scheduler.py"
+    "ax/service/tests/test_orchestrator.py"
     "ax/service/tests/test_with_db_settings_base.py"
 
     # Hangs forever
