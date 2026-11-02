From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.panel-material-ui: init at 0.16.6
Date: Mon, 02 Nov 2026 18:17:39 +0000
Message-ID: <582341.patch.88e6aff356e2@nixpkgs.nixlore.dev>
In-Reply-To: <582341@nixpkgs.nixlore.dev>
References: <582341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582341/commits/88e6aff356e262f1029fbfe6a4602deba475f38d
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Opencode DeepSeek V4.1
---
 .../panel-material-ui/default.nix             | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/panel-material-ui/default.nix

diff --git a/pkgs/development/python-modules/panel-material-ui/default.nix b/pkgs/development/python-modules/panel-material-ui/default.nix
new file mode 100644
index 000000000000..9bd9526db096
--- /dev/null
+++ b/pkgs/development/python-modules/panel-material-ui/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  bokeh,
+  packaging,
+  panel,
+  param,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "panel-material-ui";
+  version = "0.16.6";
+  format = "wheel";
+
+  src = fetchPypi {
+    pname = "panel_material_ui";
+    inherit (finalAttrs) version;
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
+  # See note on cycle in ../panel/default.nix
+  pythonImportsCheck = [ "panel_material_ui" ];
+
+  meta = {
+    description = "An extension to bring MaterialUI components to Panel";
+    homepage = "https://github.com/panel-extensions/panel-material-ui";
+    changelog = "https://github.com/panel-extensions/panel-material-ui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      locnide
+      charmoniumQ
+    ];
+  };
+})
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
