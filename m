From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "python3Packages.osc-lib: 4.5.0 -> 4.6.0"
Date: Mon, 22 Jun 2026 06:51:59 +0000
Message-ID: <534161.patch.cb4fbab700db@nixpkgs.nixlore.dev>
In-Reply-To: <534161@nixpkgs.nixlore.dev>
References: <534161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534161/commits/cb4fbab700dbe35d9cc8a0fcdc746d4df6348a98
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c49cc87b0d8eb8ff4339e759de15e339b11f5100.
Not-cherry-picked-because: reverting an erroneous backport
---
 .../python-modules/osc-lib/default.nix        | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index d36ea86e78f5..acb32b11140a 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -8,6 +8,7 @@
   oslo-i18n,
   oslo-utils,
   pbr,
+  pythonAtLeast,
   requests,
   requests-mock,
   setuptools,
@@ -18,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "osc-lib";
-  version = "4.6.0";
+  version = "4.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -56,12 +57,18 @@ buildPythonPackage rec {
 
   checkPhase =
     let
-      disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-        "osc_lib.tests.test_shell.TestShellCli.test_shell_args_cloud_public"
-        "osc_lib.tests.test_shell.TestShellCli.test_shell_args_precedence"
-        "osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_1"
-        "osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_2"
-      ];
+      disabledTests =
+        lib.optionals stdenv.hostPlatform.isDarwin [
+          "osc_lib.tests.test_shell.TestShellCli.test_shell_args_cloud_public"
+          "osc_lib.tests.test_shell.TestShellCli.test_shell_args_precedence"
+          "osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_1"
+          "osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_2"
+        ]
+        ++ lib.optionals (pythonAtLeast "3.14") [
+          # Disable test incompatible with Python 3.14+
+          # See upstream issue: https://bugs.launchpad.net/python-openstackclient/+bug/2138684
+          "osc_lib.tests.utils.test_tags.TestTagHelps"
+        ];
     in
     ''
       runHook preCheck
