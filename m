From: "alik" <asunnetcoglu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nbpreview: init at 0.10.0
Date: Sat, 23 May 2026 09:55:46 +0000
Message-ID: <523294.patch.7a063af0b84f@nixpkgs.nixlore.dev>
In-Reply-To: <523294@nixpkgs.nixlore.dev>
References: <523294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523294/commits/7a063af0b84f8822166400ac8434b2d0f84aaeb9
X-GitHub-Login: alikaansun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nbpreview/default.nix      | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/nbpreview/default.nix

diff --git a/pkgs/development/python-modules/nbpreview/default.nix b/pkgs/development/python-modules/nbpreview/default.nix
new file mode 100644
index 000000000000..eea899d994a5
--- /dev/null
+++ b/pkgs/development/python-modules/nbpreview/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  pythonRelaxDepsHook,
+  rich,
+  typer,
+  nbformat,
+  pygments,
+  ipython,
+  lxml,
+  pylatexenc,
+  httpx,
+  jinja2,
+  html2text,
+  pillow,
+  picharsso,
+  validators,
+  yarl,
+  markdown-it-py,
+  mdit-py-plugins,
+  click-help-colors,
+  term-image,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "nbpreview";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-YUTywDFf/2+D57pSaUnTcggKx3hTzCTJhRSaBO9eWao=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    rich
+    typer
+    nbformat
+    pygments
+    ipython
+    lxml
+    pylatexenc
+    httpx
+    jinja2
+    html2text
+    pillow
+    picharsso
+    validators
+    yarl
+    markdown-it-py
+    mdit-py-plugins
+    click-help-colors
+    term-image
+  ];
+
+  pythonRelaxDeps = [
+    "pillow"
+    "markdown-it-py"
+    "typer"
+    "types-click"
+  ];
+
+  postPatch = ''
+    sed -i '/types-click/d' pyproject.toml
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "A terminal viewer for Jupyter notebooks";
+    longDescription = ''
+      nbpreview renders Jupyter notebooks in your terminal.
+      It's like cat for .ipynb files — syntax-highlighted code cells,
+      rendered markdown, images, LaTeX, DataFrames, and more.
+    '';
+    homepage = "https://github.com/paw-lu/nbpreview";
+    changelog = "https://github.com/paw-lu/nbpreview/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alikaansun ];
+    mainProgram = "nbpreview";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a8a55098f63..beb11e8174da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11591,6 +11591,8 @@ self: super: with self; {
 
   nbmake = callPackage ../development/python-modules/nbmake { };
 
+  nbpreview = callPackage ../development/python-modules/nbpreview { };
+
   nbsmoke = callPackage ../development/python-modules/nbsmoke { };
 
   nbsphinx = callPackage ../development/python-modules/nbsphinx { };
