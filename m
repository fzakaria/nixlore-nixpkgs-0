From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kibot: init at 1.9.1
Date: Fri, 02 Oct 2026 11:33:30 +0000
Message-ID: <569413.patch.168543c34910@nixpkgs.nixlore.dev>
In-Reply-To: <569413@nixpkgs.nixlore.dev>
References: <569413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569413/commits/168543c3491074de451852748ac9b310dad0021a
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
index 000000000000..e4fbc778276b
--- /dev/null
+++ b/pkgs/by-name/ki/kibot/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  kicad,
+  interactive-html-bom-inti-cmnb,
+  symlinkJoin,
+}:
+
+let
+  libraries = kicad.libraries;
+
+  # KICAD10_TEMPLATE_DIR only works with a single path (it does not handle : separated paths)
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
+  version = "1.9.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "INTI-CMNB";
+    repo = "KiBot";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-aXlo2Mv9X6pxYo2gmI3zfHVDddeDLBISeo+bu4moBts=";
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
+    kicad
+    lxml
+    interactive-html-bom-inti-cmnb
+  ];
+
+  buildInputs = [ kicad ];
+
+  patches = [
+    ./fix-interactive-html-bom.patch
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/kibot \
+      --set KICAD_PATH "${kicad}" \
+      --set KICAD10_FOOTPRINT_DIR ${libraries.footprints}/share/kicad/footprints \
+      --set KICAD10_SYMBOL_DIR ${libraries.symbols}/share/kicad/symbols \
+      --set KICAD10_TEMPLATE_DIR ${template_dir} \
+      --set KICAD10_3DMODEL_DIR ${libraries.packages3d}/share/kicad/3dmodels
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
+    maintainers = with lib.maintainers; [ n3tcat ];
+    mainProgram = "kibot";
+  };
+})
