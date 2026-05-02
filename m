From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] python3Packages.comfy-angle: init at 0.1.0
Date: Sat, 02 May 2026 04:52:58 +0000
Message-ID: <515744.patch.8c4c39996d3d@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/8c4c39996d3de952d7f0c822d83923bd9766f981
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfy-angle/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfy-angle/default.nix

diff --git a/pkgs/development/python-modules/comfy-angle/default.nix b/pkgs/development/python-modules/comfy-angle/default.nix
new file mode 100644
index 000000000000..021a0137d30e
--- /dev/null
+++ b/pkgs/development/python-modules/comfy-angle/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  libGL,
+  setuptools,
+  stdenv,
+  comfyui,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comfy-angle";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Comfy-Org";
+    repo = "comfy-angle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FnS2aQmPb5a3dO9m5McpO5Kfyy1aOaboc+oAtYqauQo=";
+  };
+
+  postPatch = ''
+    mkdir -p comfy_angle/libs
+    ln -s ${lib.getLib libGL}/lib/{libEGL,libGLESv2}${stdenv.hostPlatform.extensions.sharedLibrary} comfy_angle/libs/
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  # Repository has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfy_angle" ];
+
+  meta = {
+    description = "Redistributable ANGLE libraries";
+    homepage = "https://github.com/Comfy-Org/comfy-aimdo";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 381e1c128b0f..257ebd4dfe73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3459,6 +3459,8 @@ self: super: with self; {
 
   comfy-aimdo = callPackage ../development/python-modules/comfy-aimdo { };
 
+  comfy-angle = callPackage ../development/python-modules/comfy-angle { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
