From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rendercv: 2.6 -> 2.7
Date: Fri, 06 Mar 2026 16:57:32 +0000
Message-ID: <497270.patch.195196bcb423@nixpkgs.nixlore.dev>
In-Reply-To: <497270@nixpkgs.nixlore.dev>
References: <497270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497270/commits/195196bcb4234f29e74b405b991da9c34417ab7a
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix_theme_directory_permissions.patch     | 42 +++++++++++++++++++
 pkgs/by-name/re/rendercv/package.nix          | 22 +++++++---
 2 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/re/rendercv/fix_theme_directory_permissions.patch

diff --git a/pkgs/by-name/re/rendercv/fix_theme_directory_permissions.patch b/pkgs/by-name/re/rendercv/fix_theme_directory_permissions.patch
new file mode 100644
index 000000000000..95f2666decce
--- /dev/null
+++ b/pkgs/by-name/re/rendercv/fix_theme_directory_permissions.patch
@@ -0,0 +1,42 @@
+diff --git a/src/rendercv/cli/create_theme_command/create_theme_command.py b/src/rendercv/cli/create_theme_command/create_theme_command_fixed.py
+index 3812d5b..42a69db 100644
+--- a/src/rendercv/cli/create_theme_command/create_theme_command.py
++++ b/src/rendercv/cli/create_theme_command/create_theme_command_fixed.py
+@@ -1,3 +1,4 @@
++import os
+ import pathlib
+ import textwrap
+ from typing import Annotated
+@@ -35,11 +36,21 @@ def cli_command_create_theme(
+ 
+     copy_templates("typst", new_theme_folder)
+ 
++    # Explicit directory permissions
++    pathlib.Path.chmod(new_theme_folder, 0o755)
++    # Explicit files and sub-directories permissions recursively
++    for root, directories, files in os.walk(new_theme_folder):
++        for directory in directories:
++            pathlib.Path.chmod(pathlib.Path(root) / directory, 0o755)
++        for file in files:
++            pathlib.Path.chmod(pathlib.Path(root) / file, 0o644)
++
+     # Create the __init__.py file for the new theme:
+     create_init_file_for_theme(theme_name, new_theme_folder / "__init__.py")
+ 
+     # Build the panel
+-    message = textwrap.dedent(f"""
++    message = textwrap.dedent(
++        f"""
+         [green]✓[/green] Created your custom theme: [purple]./{theme_name}[/purple]
+ 
+         What you can do with this theme:
+@@ -52,7 +63,8 @@ def cli_command_create_theme(
+         To use your theme, set in your YAML input file:
+         [cyan]  design:
+         [cyan]    theme: {theme_name}
+-    """).strip("\n")
++    """
++    ).strip("\n")
+ 
+     print(
+         rich.panel.Panel(
diff --git a/pkgs/by-name/re/rendercv/package.nix b/pkgs/by-name/re/rendercv/package.nix
index 2d3594d2a855..3a2b0ab3fd44 100644
--- a/pkgs/by-name/re/rendercv/package.nix
+++ b/pkgs/by-name/re/rendercv/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rendercv";
-  version = "2.6";
+  version = "2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rendercv";
     repo = "rendercv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lGeZt/ctNmZu6kSTpH4JTmgOwR9gS6RVkWu0gr4FK4k=";
+    hash = "sha256-2ClS/RwfAhjo+bh1fTiir1YCVelDJPOjp+Z3GHVzF4E=";
   };
 
   build-system = with python3Packages; [ uv-build ];
@@ -26,20 +26,29 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pycountry
     pydantic-extra-types
     ruamel-yaml
-    packaging
+    markdown
     # full
     typer
-    markdown
     watchdog
     typst
     rendercv-fonts
+    packaging
   ];
 
   pythonRelaxDeps = [
     "phonenumbers"
-    "pydantic-extra-types"
+    "markdown"
   ];
 
+  patches = [
+    ./fix_theme_directory_permissions.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.3,<0.11.0" "uv_build"
+  '';
+
   pythonImportsCheck = [ "rendercv" ];
 
   nativeCheckInputs = with python3Packages; [
@@ -51,6 +60,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # It fails due to missing internet resources
     "tests/renderer/test_pdf_png.py"
     "tests/cli/render_command/test_render_command.py"
+    "tests/test_pyodide.py"
   ];
 
   doCheck = true;
@@ -58,7 +68,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Typst-based CV/resume generator";
     homepage = "https://rendercv.com";
-    changelog = "https://docs.rendercv.com/changelog/#26-december-23-2025";
+    changelog = "https://docs.rendercv.com/changelog/#27-march-6-2026";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ theobori ];
     mainProgram = "rendercv";
