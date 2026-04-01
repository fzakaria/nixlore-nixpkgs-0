From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] kibot: init at 1.8.5
Date: Wed, 01 Apr 2026 23:35:46 +0000
Message-ID: <505852.patch.32c555700401@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852/commits/32c555700401c595c7c41b67ed90ec238b9876cd
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ki/kibot/fix-interactive-html-bom.patch   | 28 +++++++
 pkgs/by-name/ki/kibot/package.nix             | 83 +++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/ki/kibot/fix-interactive-html-bom.patch
 create mode 100644 pkgs/by-name/ki/kibot/package.nix

diff --git a/pkgs/by-name/ki/kibot/fix-interactive-html-bom.patch b/pkgs/by-name/ki/kibot/fix-interactive-html-bom.patch
new file mode 100644
index 000000000000..5ff10c0c0dfb
--- /dev/null
+++ b/pkgs/by-name/ki/kibot/fix-interactive-html-bom.patch
@@ -0,0 +1,28 @@
+diff --git a/kibot/out_ibom.py b/kibot/out_ibom.py
+index ac300744..37f97a1c 100644
+--- a/kibot/out_ibom.py
++++ b/kibot/out_ibom.py
+@@ -10,12 +10,7 @@ Dependencies:
+     github: INTI-CMNB/InteractiveHtmlBom
+     command: generate_interactive_bom.py
+     no_cmd_line_version_old: true
+-    plugin_dirs:
+-      - InteractiveHtmlBom
+-      - InteractiveHtmlBom/InteractiveHtmlBom
+-      - org_openscopeproject_InteractiveHtmlBom
+-      - org_openscopeproject_InteractiveHtmlBom/InteractiveHtmlBom
+-    version: 2.7.0
++    version: 2.10.0
+     downloader: pytool
+     id: ibom
+ """
+@@ -204,9 +199,6 @@ class IBoMOptions(VariantOptions):
+                 else:
+                     logger.warning(W_NONETLIST+"The file name used in `extra_data_file` doesn't exist")
+         cmd = [tool, pcb_name, '--dest-dir', output_dir, '--no-browser', ]
+-        if not which(tool) and not os.access(tool, os.X_OK):
+-            # Plugin could be installed without execute flags
+-            cmd.insert(0, 'python3')
+         # Apply variants/filters
+         to_remove = ','.join(self.get_not_fitted_refs(parent=True))
+         if self.blacklist and to_remove:
diff --git a/pkgs/by-name/ki/kibot/package.nix b/pkgs/by-name/ki/kibot/package.nix
new file mode 100644
index 000000000000..01ead981dda2
--- /dev/null
+++ b/pkgs/by-name/ki/kibot/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  kicad9,
+  interactive-html-bom-inti-cmnb,
+  symlinkJoin,
+}:
+
+let
+  libraries = kicad9.libraries;
+
+  # KICAD9_TEMPLATE_DIR only works with a single path (it does not handle : separated paths)
+  # but it's used to find both the templates and the symbol/footprint library tables
+  # https://gitlab.com/kicad/code/kicad/-/issues/14792
+  template_dir = symlinkJoin {
+    name = "KiCad_template_dir";
+    paths = with libraries; [
+      "${templates}/share/kicad/template"
+      "${footprints}/share/kicad/template"
+      "${symbols}/share/kicad/template"
+    ];
+  };
+in
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "kibot";
+  version = "1.8.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "INTI-CMNB";
+    repo = "KiBot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9evd7zTGg0csoKGT46w0sE+Ug0Gtn2LuiOlmw4mcNcQ=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  pythonPath = with python3Packages; [
+    kiauto
+    pyyaml
+    xlsxwriter
+    colorama
+    requests
+    qrcodegen
+    markdown2
+    lark
+    kicad9
+    lxml
+    interactive-html-bom-inti-cmnb
+  ];
+
+  buildInputs = [ kicad9 ];
+
+  patches = [
+    ./fix-interactive-html-bom.patch
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/kibot \
+      --set KICAD_PATH "${kicad9}" \
+      --set KICAD9_FOOTPRINT_DIR ${libraries.footprints}/share/kicad/footprints \
+      --set KICAD9_SYMBOL_DIR ${libraries.symbols}/share/kicad/symbols \
+      --set KICAD9_TEMPLATE_DIR ${template_dir} \
+      --set KICAD9_3DMODEL_DIR ${libraries.packages3d}/share/kicad/3dmodels
+  '';
+
+  postInstall = ''
+    find $out -name '*.pyc' -delete
+    find $out -name '__pycache__' -type d -exec rm -r {} +
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Tool for generating fabrication and documentation files for KiCad";
+    homepage = "https://github.com/INTI-CMNB/KiBot";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ scd31 ];
+    mainProgram = "kibot";
+  };
+})
