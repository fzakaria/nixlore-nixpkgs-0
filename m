From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.panel-material-ui: init at 0.16.7
Date: Thu, 12 Nov 2026 20:52:56 +0000
Message-ID: <587368.patch.ef49e500099b@nixpkgs.nixlore.dev>
In-Reply-To: <587368@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368/commits/ef49e500099b89a918cdea1e3a70101454110491
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mutual dependency with python3Packages.panel

Assisted-by: Devin SWE-2
---
 .../panel-material-ui/default.nix             | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/panel-material-ui/default.nix

diff --git a/pkgs/development/python-modules/panel-material-ui/default.nix b/pkgs/development/python-modules/panel-material-ui/default.nix
new file mode 100644
index 000000000000..66d12d8a850e
--- /dev/null
+++ b/pkgs/development/python-modules/panel-material-ui/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  bokeh,
+  packaging,
+  panel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "panel-material-ui";
+  version = "0.16.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "panel_material_ui";
+    inherit (finalAttrs) version;
+    hash = "sha256-LrP7If6+EXP3K9fbU32IiikUBvpZ558zUZNy7EFdqZU=";
+  };
+
+  # The sdist already ships the compiled JS bundle; compiling it would
+  # require node and panel, which depends on this package
+  env.PANEL_MATERIAL_UI_SKIP_COMPILE = "1";
+
+  postPatch = ''
+    # panel is only needed at build time to compile the JS bundle
+    substituteInPlace pyproject.toml \
+      --replace-fail '"panel >=1.9.0", ' ""
+  '';
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  # Circular dependency: panel-material-ui is only ever imported through
+  # panel, which depends on it
+  pythonRemoveDeps = [ "panel" ];
+
+  dependencies = [
+    bokeh
+    packaging
+  ];
+
+  nativeCheckInputs = [
+    (panel.override { withMaterialUi = false; })
+  ];
+
+  meta = {
+    description = "MaterialUI components for Panel";
+    homepage = "https://github.com/panel-extensions/panel-material-ui";
+    changelog = "https://github.com/panel-extensions/panel-material-ui/blob/main/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5397bad75eec..03b5b0e9cfd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13399,6 +13399,8 @@ self: super: with self; {
 
   panel = callPackage ../development/python-modules/panel { };
 
+  panel-material-ui = callPackage ../development/python-modules/panel-material-ui { };
+
   panflute = callPackage ../development/python-modules/panflute { };
 
   panphon = callPackage ../development/python-modules/panphon { };
