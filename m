From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rendercv: init at 2.2
Date: Sat, 02 Aug 2025 13:37:52 +0000
Message-ID: <430377.patch.b318c694c9a0@nixpkgs.nixlore.dev>
In-Reply-To: <430377@nixpkgs.nixlore.dev>
References: <430377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430377/commits/b318c694c9a01b5c0ee78d135e3c8811d5979a15
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rendercv/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/re/rendercv/package.nix

diff --git a/pkgs/by-name/re/rendercv/package.nix b/pkgs/by-name/re/rendercv/package.nix
new file mode 100644
index 000000000000..01c7872ff46c
--- /dev/null
+++ b/pkgs/by-name/re/rendercv/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rendercv";
+  version = "2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rendercv";
+    repo = "rendercv";
+    tag = "v${version}";
+    hash = "sha256-bIEuzMGV/l8Cunc4W04ESFYTKhNH+ffkA6eXGbyu3A0=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    jinja2
+    phonenumbers
+    email-validator
+    pydantic
+    pycountry
+    pydantic-extra-types
+    ruamel-yaml
+    # full
+    typer
+    markdown
+    watchdog
+    typst
+    rendercv-fonts
+    packaging
+  ];
+
+  pythonRelaxDeps = [
+    "phonenumbers"
+    "pydantic-extra-types"
+    "pydantic"
+    "ruamel-yaml"
+  ];
+
+  pythonImportsCheck = [ "rendercv" ];
+
+  nativeCheckInputs = with python3Packages; [
+    pypdf
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    "test_are_all_the_theme_files_the_same"
+    # It needs internet to download resources
+    "test_render_a_pdf_from_typst"
+    "test_render_pngs_from_typst"
+    "test_render_command_overriding_input_file_settings"
+  ];
+
+  disabledTestPaths = [
+    # It fails due to missing internet resources
+    "tests/test_cli.py"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Typst-based CV/resume generator";
+    homepage = "https://rendercv.com";
+    changelog = "https://docs.rendercv.com/changelog/#22-january-25-2025";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+    mainProgram = "rendercv";
+  };
+}
