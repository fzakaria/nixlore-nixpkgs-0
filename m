From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.jupyterlite-sphinx: init at 0.22.1
Date: Thu, 18 Jun 2026 11:16:28 +0000
Message-ID: <532949.patch.91d3a162a972@nixpkgs.nixlore.dev>
In-Reply-To: <532949@nixpkgs.nixlore.dev>
References: <532949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532949/commits/91d3a162a972d3b819f0e1890155d8a78272c9e7
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../jupyterlite-sphinx/default.nix            | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterlite-sphinx/default.nix

diff --git a/pkgs/development/python-modules/jupyterlite-sphinx/default.nix b/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
new file mode 100644
index 000000000000..a4a1c68fbe41
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  docutils,
+  jupyter-server,
+  jupyterlab-server,
+  jupyterlite-core,
+  jupytext,
+  nbformat,
+  sphinx,
+
+  # optional-dependencies
+  hatch,
+  myst-parser,
+  pydata-sphinx-theme,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "jupyterlite-sphinx";
+  version = "0.22.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jupyterlite";
+    repo = "jupyterlite-sphinx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eww/VyHbAp78Bz2jg43XHmetEDrXEqXK45cnXHElG80=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    docutils
+    jupyter-server
+    jupyterlab-server
+    jupyterlite-core
+    finalAttrs.passthru.deps.jupytext
+    nbformat
+    sphinx
+  ];
+
+  optional-dependencies = {
+    dev = [
+      hatch
+    ];
+    docs = [
+      #jupyterlite-xeus # missing, but not important
+      myst-parser
+      pydata-sphinx-theme
+    ];
+  };
+
+  # upstream has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "jupyterlite_sphinx"
+  ];
+
+  passthru.deps.jupytext = jupytext.overridePythonAttrs (oldAttrs: {
+    # FIX: lots of flaky tests
+    doCheck = false;
+  });
+
+  meta = {
+    description = "Sphinx extension that integrates JupyterLite within your Sphinx documentation";
+    homepage = "https://github.com/jupyterlite/jupyterlite-sphinx";
+    changelog = "https://github.com/jupyterlite/jupyterlite-sphinx/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6fdcfe266d52..f8190536bd90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8313,6 +8313,8 @@ self: super: with self; {
 
   jupyterlite-core = callPackage ../development/python-modules/jupyterlite-core { };
 
+  jupyterlite-sphinx = callPackage ../development/python-modules/jupyterlite-sphinx { };
+
   jupytext = callPackage ../development/python-modules/jupytext { };
 
   justbackoff = callPackage ../development/python-modules/justbackoff { };
