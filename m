From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/39] python3Packages.comfyui-frontend-package: 1.27.2
Date: Wed, 10 Sep 2025 17:58:11 +0000
Message-ID: <441841.patch.ea2382059ee9@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/ea2382059ee9a7ebdd30056dc13c44ac6b55e716
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-frontend-package/default.nix      | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 84 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/comfyui-frontend-package/default.nix

diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
new file mode 100644
index 000000000000..134296733653
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+
+  pnpm_10,
+  nodejs,
+}:
+buildPythonPackage rec {
+  pname = "comfyui-frontend-package";
+  version = "1.27.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.9";
+
+  # uses localhost for testing
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "Comfy-Org";
+    repo = "ComfyUI_frontend";
+    rev = "v${version}";
+    hash = "sha256-LQo0QtbUwrAcVFlGUVsDn2KUkFtuNSnQ+smFhgy9IUk=";
+  };
+
+  # used by setup.py
+  env.COMFYUI_FRONTEND_VERSION = version;
+  # prevents vitest scrolling logging
+  env.CI = true;
+
+  pnpmDeps = pnpm_10.fetchDeps {
+    inherit pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-1yybYPgryuqc+PMwU0DRN+3chjKMWXjjnWaRO0U/Ilw=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10.configHook
+  ];
+
+  # bypass useless nx
+  # also switch to a non-interactive reporter to avoid logging spam
+  postPatch = ''
+    substituteInPlace ./package.json \
+      --replace-fail "nx build" "vite build" \
+      --replace-fail "nx run test" "vitest run --reporter=basic"
+  '';
+
+  preBuild = ''
+    pnpm run build
+    mv ./dist ./comfyui_frontend_package/comfyui_frontend_package/static
+    # dir containing setup.py
+    cd ./comfyui_frontend_package
+  '';
+
+  # skip performance tests as they are quite tightly timed and as a result
+  # are hardware dependent
+  # > expected 3.2442849999997634 to be less than 2
+  checkPhase = ''
+    runHook preCheck
+
+    cd ..
+    pnpm run test:unit -- --exclude tests-ui/tests/performance/*
+    # dir containing setup.py
+    cd ./comfyui_frontend_package
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "comfyui_frontend_package" ];
+
+  meta = {
+    description = "Official front-end implementation of ComfyUI";
+    homepage = "https://github.com/Comfy-Org/ComfyUI_frontend/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 70fe5ea6a915..0646d9f1581a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3122,9 +3122,9 @@ self: super: with self; {
 
   comfyui-embedded-docs = callPackage ../development/python-modules/comfyui-embedded-docs { };
 
-  comicapi = callPackage ../development/python-modules/comicapi { };
+  comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
 
-  comfyui-workflow-templates = callPackage ../development/python-modules/comfyui-workflow-templates { };
+  comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
 
