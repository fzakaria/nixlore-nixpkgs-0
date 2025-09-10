From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/39] comfy custom nodes poc
Date: Wed, 10 Sep 2025 17:58:14 +0000
Message-ID: <441841.patch.753390ef3c65@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/753390ef3c65159a7f82bde186de79f0569bb1aa
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comfyui/node-builder.nix      | 40 +++++++++++
 .../by-name/co/comfyui/nodes/comfyui-gguf.nix | 71 +++++++++++++++++++
 pkgs/by-name/co/comfyui/package.nix           | 13 +++-
 3 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/co/comfyui/node-builder.nix
 create mode 100644 pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix

diff --git a/pkgs/by-name/co/comfyui/node-builder.nix b/pkgs/by-name/co/comfyui/node-builder.nix
new file mode 100644
index 000000000000..a4cc3ce5ae5b
--- /dev/null
+++ b/pkgs/by-name/co/comfyui/node-builder.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  pythonPackages,
+  stdenvNoCC,
+
+  bandit,
+}:
+{
+  pname,
+  banditSkipChecks ? [],
+  ...
+}@attrs:
+stdenvNoCC.mkDerivation (oa: attrs // {
+  pname = "comfyui-node-${pname}";
+
+  dontBuild = true;
+
+  nativeCheckInputs = [
+    bandit
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    bandit -r . ${lib.optionalString (banditSkipChecks != []) "-s ${lib.concatStringsSep "," banditSkipChecks}"}
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/${pythonPackages.python.sitePackages}/custom_nodes/
+    cd ..
+    mv ${oa.src.name} $out/${pythonPackages.python.sitePackages}/custom_nodes/${pname}
+
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix b/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix
new file mode 100644
index 000000000000..f16ac9dbaa10
--- /dev/null
+++ b/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkComfyuiNode,
+  python3Packages,
+}:
+
+mkComfyuiNode rec {
+  pname = "comfyui-gguf";
+  version = "2.0.0-unstable-2025-09-14";
+
+  src = fetchFromGitHub {
+    owner = "city96";
+    repo = "ComfyUI-GGUF";
+    rev = "be2a08330d7ec232d684e50ab938870d7529471e";
+    hash = "sha256-NtpoLwlcMXeVCffZmQeHKDl9hM6gCBprdnhHblrWQ20=";
+  };
+
+  banditSkipChecks = [
+    # LOW - some basic asserts for object types
+    "B101"
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.gguf
+  ];
+
+  meta = {
+    description = "GGUF Quantization support for native ComfyUI models";
+    homepage = "https://github.com/city96/ComfyUI-GGUF/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
+
+# {
+#   lib,
+#   buildPythonPackage,
+#   fetchFromGitHub,
+
+#   setuptools,
+
+#   unittestCheckHook,
+# }:
+
+# buildPythonPackage rec {
+#   pname = "comfyui-gguf";
+#   version = "2.0.0-unstable-2025-09-14";
+#   pyproject = true;
+
+#   src = fetchFromGitHub {
+#     owner = "city96";
+#     repo = "ComfyUI-GGUF";
+#     rev = "be2a08330d7ec232d684e50ab938870d7529471e";
+#     hash = "sha256-NtpoLwlcMXeVCffZmQeHKDl9hM6gCBprdnhHblrWQ20=";
+#   };
+#   build-system = [ setuptools ];
+
+#   pythonImportsCheck = [ "comfyui_gguf" ];
+
+#   meta = {
+#     description = "Embedded documentation for ComfyUI nodes";
+#     homepage = "https://github.com/Comfy-Org/embedded-docs/";
+#     license = lib.licenses.gpl3Only;
+#     maintainers = with lib.maintainers; [
+#       jk
+#     ];
+#   };
+# }
diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 9ec3bbf9be99..af917d35e643 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -3,6 +3,10 @@
   python3Packages,
   fetchFromGitHub,
   makeWrapper,
+
+  additionalDependencies ? [],
+
+  callPackage,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -58,7 +62,7 @@ python3Packages.buildPythonApplication rec {
     tqdm
     transformers
     yarl
-  ];
+  ] ++ additionalDependencies;
 
   installPhase = ''
     runHook preInstall
@@ -94,6 +98,13 @@ python3Packages.buildPythonApplication rec {
     runHook postInstallCheck
   '';
 
+  # python3Packages.
+  passthru.plugins.comfyui-gguf = callPackage ./nodes/comfyui-gguf.nix {
+    mkComfyuiNode = passthru.mkComfyuiNode;
+    # pythonPackages = python3Packages;
+  };
+  passthru.mkComfyuiNode = callPackage ./node-builder.nix { pythonPackages = python3Packages; };
+
   meta = {
     description = "The most powerful and modular diffusion model GUI, api and backend with a graph/nodes interface";
     homepage = "https://github.com/comfyanonymous/ComfyUI";
