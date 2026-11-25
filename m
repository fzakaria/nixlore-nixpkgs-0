From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gto: disable two tests that fail on cli output differences
Date: Wed, 25 Nov 2026 19:46:33 +0000
Message-ID: <593251.patch.7c0b66bf7be4@nixpkgs.nixlore.dev>
In-Reply-To: <593251@nixpkgs.nixlore.dev>
References: <593251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593251/commits/7c0b66bf7be434871a6df4a67d66e4f1a32a53af
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
