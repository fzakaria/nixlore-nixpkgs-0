From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.panel-material-ui: init at 0.16.6
Date: Tue, 03 Nov 2026 23:38:39 +0000
Message-ID: <582890.patch.7c701f0b7d1c@nixpkgs.nixlore.dev>
In-Reply-To: <582890@nixpkgs.nixlore.dev>
References: <582890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582890/commits/7c701f0b7d1caa2c141399674a990f9bfbf7375a
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a cyclic dependency from panel-material-ui to panel and back.

This package is needed to upgrade Panel to 1.10.0

Assisted-by: Opencode DeepSeek V4.1
---
 .../panel-material-ui/default.nix             | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/panel-material-ui/default.nix

diff --git a/pkgs/development/python-modules/panel-material-ui/default.nix b/pkgs/development/python-modules/panel-material-ui/default.nix
new file mode 100644
index 000000000000..9bb933b8e9a4
--- /dev/null
+++ b/pkgs/development/python-modules/panel-material-ui/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  bokeh,
+  packaging,
+  panel,
+  param,
+}:
+let
+  version = "0.16.6";
+in buildPythonPackage {
+  pname = "panel-material-ui";
+  inherit version;
+  format = "wheel";
+
+  src = fetchPypi {
+    pname = "panel_material_ui";
+    inherit version;
+    format = "wheel";
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-doTIK7iayFNrZy2h+eNQNpMcR+9TXFDwc2T6RBJpU3E=";
+  };
+
+  dependencies = [
+    bokeh
+    packaging
+    panel
+    param
+  ];
+
+  pythonImportsCheck = [ "panel_material_ui" ];
+
+  meta = {
+    description = "An extension to bring MaterialUI components to Panel";
+    homepage = "https://github.com/panel-extensions/panel-material-ui";
+    changelog = "https://github.com/panel-extensions/panel-material-ui/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ charmoniumQ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 571fbc2892af..32ebf2fb1ccd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13233,6 +13233,8 @@ self: super: with self; {
 
   panel = callPackage ../development/python-modules/panel { };
 
+  panel-material-ui = callPackage ../development/python-modules/panel-material-ui { };
+
   panflute = callPackage ../development/python-modules/panflute { };
 
   panphon = callPackage ../development/python-modules/panphon { };
