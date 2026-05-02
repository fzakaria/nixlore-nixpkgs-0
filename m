From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] python3Packages.comfyui-frontend-package: init at 1.47.10
Date: Sat, 02 May 2026 04:53:01 +0000
Message-ID: <515744.patch.e3f7692799e8@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/e3f7692799e8250664adb8621d1ec957ef885f5c
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-frontend-package/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-frontend-package/default.nix

diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
new file mode 100644
index 000000000000..88b88429dc20
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  comfyui,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comfyui-frontend-package";
+  version = "1.47.10";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_frontend_package";
+    inherit (finalAttrs) version;
+    hash = "sha256-+nGk04r/AtHsoc+Rgg/NOe7+ErFlOlmFCNfFao1QlGo=";
+  };
+
+  build-system = [ setuptools ];
+
+  env = {
+    COMFYUI_FRONTEND_VERSION = finalAttrs.version;
+  };
+
+  # Package only ships the prebuilt frontend bundle; no tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_frontend_package" ];
+
+  meta = {
+    description = "Frontend assets for ComfyUI";
+    homepage = "https://github.com/Comfy-Org/ComfyUI_frontend";
+    license = lib.licenses.gpl3Only;
+    inherit (comfyui.meta) maintainers;
+    # The frontend is fetched as a prebuilt PyPI sdist. Building from source
+    # is tracked as a follow-up (see nixpkgs#441841).
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa3f58293815..0b7305573a29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3465,6 +3465,8 @@ self: super: with self; {
 
   comfyui-embedded-docs = callPackage ../development/python-modules/comfyui-embedded-docs { };
 
+  comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
