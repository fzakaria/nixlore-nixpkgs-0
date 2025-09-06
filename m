From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.euporie: init at 2.8.13
Date: Sat, 06 Sep 2025 00:42:40 +0000
Message-ID: <440551.patch.943fa98bf79a@nixpkgs.nixlore.dev>
In-Reply-To: <440551@nixpkgs.nixlore.dev>
References: <440551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440551/commits/943fa98bf79a681ec1604d4f98cc6ba427f2d261
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is added as a Python module so that its ipykernel can
access other modules defined within a common environment.

The TUI notebook app can be tested with:

    nix-shell \
        -I nixpkgs=./ \
        -p "python3.withPackages(ps: with ps; [ euporie ])" \
        --command euporie-notebook

Co-authored-by: renesat <self@renesat.me>
GitHub: closes https://github.com/NixOS/nixpkgs/issues/374033
---
 .../python-modules/euporie/default.nix        | 116 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/development/python-modules/euporie/default.nix

diff --git a/pkgs/development/python-modules/euporie/default.nix b/pkgs/development/python-modules/euporie/default.nix
new file mode 100644
index 000000000000..1d9ccd3f0a14
--- /dev/null
+++ b/pkgs/development/python-modules/euporie/default.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  hatchling,
+  aenum,
+  aiohttp,
+  prompt-toolkit,
+  pygments,
+  nbformat,
+  jupyter-client,
+  typing-extensions,
+  fastjsonschema,
+  platformdirs,
+  pyperclip,
+  imagesize,
+  markdown-it-py,
+  linkify-it-py,
+  mdit-py-plugins,
+  flatlatex,
+  timg,
+  pillow,
+  sixelcrop,
+  universal-pathlib,
+  fsspec,
+  jupytext,
+  ipykernel,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  python-magic,
+  html2text,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "euporie";
+  version = "2.8.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "joouha";
+    repo = "euporie";
+    tag = "v${version}";
+    hash = "sha256-T+Zec5vb+y5qf7Xvv+QtVG+olnv2C0933tCJbEQAJuU=";
+  };
+
+  build-system = [
+    setuptools
+    hatchling
+  ];
+
+  dependencies = [
+    aenum
+    aiohttp
+    prompt-toolkit
+    pygments
+    nbformat
+    jupyter-client
+    typing-extensions
+    fastjsonschema
+    platformdirs
+    pyperclip
+    imagesize
+    markdown-it-py
+    linkify-it-py
+    mdit-py-plugins
+    flatlatex
+    timg
+    pillow
+    sixelcrop
+    universal-pathlib
+    fsspec
+    jupytext
+    ipykernel
+  ];
+
+  pythonRelaxDeps = [
+    "aenum"
+    "linkify-it-py"
+    "markdown-it-py"
+    "mdit-py-plugins"
+    "platformdirs"
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    python-magic
+    html2text
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Jupyter notebooks in the terminal";
+    longDescription = ''
+      Similar to `jupyter lab` or `jupyter notebook`, This package
+      can only be used inside a python environment. To quickly summon
+      a python environment with euporie, you can use:
+      ```
+      nix-shell -p 'python3.withPackages (ps: with ps; [ euporie ])'
+      ```
+    '';
+    homepage = "https://euporie.readthedocs.io/";
+    license = lib.licenses.mit;
+    mainProgram = "euporie";
+    maintainers = with lib.maintainers; [
+      euxane
+      renesat
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a2e7f00337b..19bc5871969a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4805,6 +4805,8 @@ self: super: with self; {
 
   eufylife-ble-client = callPackage ../development/python-modules/eufylife-ble-client { };
 
+  euporie = callPackage ../development/python-modules/euporie { };
+
   eval-type-backport = callPackage ../development/python-modules/eval-type-backport { };
 
   evaluate = callPackage ../development/python-modules/evaluate { };
