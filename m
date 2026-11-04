From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 4.25.3 -> 5.3.3
Date: Wed, 04 Nov 2026 00:25:31 +0000
Message-ID: <582920.patch.e9e2adf4910f@nixpkgs.nixlore.dev>
In-Reply-To: <582920@nixpkgs.nixlore.dev>
References: <582920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582920/commits/e9e2adf4910fa20c27046dd952215f8ace491f00
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../python-modules/cyclopts/default.nix            | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 389a4488160a..74ccbe215dda 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "4.25.3";
+  version = "5.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BlxlOegVi5V4XS1Mm52xpDvLoqCwC9IYEAkgNbTesfQ=";
+    hash = "sha256-/Ued5ds3kw++kQt07z9p5SzYTSrV6G9IZAsjN9bxT8k=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
@@ -88,6 +88,16 @@ buildPythonPackage (finalAttrs: {
     "test_behavior[zsh-subcommand-prefix]"
     "test_path_completion_action"
     "test_requires_equals_eq_form_value_completion"
+    # zsh completion in the build sandbox returns the completion cancel
+    # character instead of the candidates
+    "test_e2e_option_value[zsh"
+    "test_e2e_option_value_prefix[zsh"
+    "test_e2e_descriptions[zsh"
+    "test_e2e_subcommand_named_like_path_executable[zsh"
+    "test_e2e_eq_form_option_value[zsh"
+    "test_e2e_dependent_completion[zsh"
+    "test_e2e_wire_protocol_forward_compat[zsh"
+    "test_e2e_default_completer_positional_with_subcommands[zsh"
   ];
 
   meta = {
