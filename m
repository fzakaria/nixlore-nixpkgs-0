From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] python3Packages.comfyui-manager: init at 4.2.2
Date: Sat, 02 May 2026 04:53:10 +0000
Message-ID: <515744.patch.d7cb9ec9f170@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/d7cb9ec9f17062686c2cba29546015d2f7f91c89
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-manager/default.nix               | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-manager/default.nix

diff --git a/pkgs/development/python-modules/comfyui-manager/default.nix b/pkgs/development/python-modules/comfyui-manager/default.nix
new file mode 100644
index 000000000000..71020dd0ee64
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-manager/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  chardet,
+  gitpython,
+  huggingface-hub,
+  pygithub,
+  rich,
+  toml,
+  transformers,
+  typer,
+  typing-extensions,
+  uv,
+  comfyui,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comfyui-manager";
+  version = "4.2.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_manager";
+    inherit (finalAttrs) version;
+    hash = "sha256-7kjoOOetsHroQzLpu0+nvzZFVkNwxGz4qHBviNA0G8Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    chardet
+    gitpython
+    huggingface-hub
+    pygithub
+    rich
+    toml
+    transformers
+    typer
+    typing-extensions
+    uv
+  ];
+
+  # `comfyui_manager/__init__.py` imports `comfy.cli_args` at module-load
+  # time — that only resolves inside a running ComfyUI process, so a regular
+  # `import comfyui_manager` cannot succeed in isolation.
+  doCheck = false;
+
+  meta = {
+    description = "Custom-node manager extension for ComfyUI";
+    homepage = "https://github.com/ltdrdata/ComfyUI-Manager";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cm-cli";
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5cc312df00de..fa10c102c4ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3467,6 +3467,8 @@ self: super: with self; {
 
   comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
 
+  comfyui-manager = callPackage ../development/python-modules/comfyui-manager { };
+
   comfyui-workflow-templates =
     callPackage ../development/python-modules/comfyui-workflow-templates
       { };
