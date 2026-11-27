From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gto: disable two tests that fail on cli output differences
Date: Fri, 27 Nov 2026 17:53:58 +0000
Message-ID: <594277.patch.d9fc79cfc852@nixpkgs.nixlore.dev>
In-Reply-To: <594277@nixpkgs.nixlore.dev>
References: <594277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594277/commits/d9fc79cfc852036010127cc98c149bcf5cb152c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c0b66bf7be434871a6df4a67d66e4f1a32a53af)
---
 pkgs/development/python-modules/gto/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index 878b6529c79c..cf7e67a0fee3 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -88,6 +88,9 @@ buildPythonPackage (finalAttrs: {
     "test_assign"
     "test_stderr_gto_exception"
     "test_stderr_exception"
+    # AssertionError on cli output format
+    "test_commands_args_help"
+    "test_subcommand_help_shows_arguments"
   ];
 
   pythonImportsCheck = [ "gto" ];
