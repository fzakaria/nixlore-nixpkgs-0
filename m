From: "bileamScheuvens" <benedictbileam@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.trackio: init at 0.26.0
Date: Tue, 09 Jun 2026 14:19:24 +0000
Message-ID: <529960.patch.a6821c05b987@nixpkgs.nixlore.dev>
In-Reply-To: <529960@nixpkgs.nixlore.dev>
References: <529960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529960/commits/a6821c05b9877340ab9af3a4f6100bf79e288760
X-GitHub-Login: bileamScheuvens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trackio/default.nix        | 108 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/development/python-modules/trackio/default.nix

diff --git a/pkgs/development/python-modules/trackio/default.nix b/pkgs/development/python-modules/trackio/default.nix
new file mode 100644
index 000000000000..8f54d7af9a68
--- /dev/null
+++ b/pkgs/development/python-modules/trackio/default.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  hatchling,
+  gradio-client,
+  huggingface-hub,
+  nodejs,
+  npmHooks,
+  numpy,
+  orjson,
+  pillow,
+  python-multipart,
+  starlette,
+  tomli,
+  uvicorn,
+  psutil,
+  playwright,
+  pytest,
+  pytest-playwright,
+  ruff,
+  nvidia-ml-py,
+  mcp,
+  pyarrow,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: rec {
+  pname = "trackio";
+  version = "0.26.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gradio-app";
+    repo = "trackio";
+    tag = "trackio@${finalAttrs.version}";
+    hash = "sha256-d2eWN+7lAlcnQwc5RVZvFlYv2CDhEPXZ329al5Rg44g=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    src = "${src}/trackio/frontend";
+    hash = "sha256-q1XMYwmQOULuReHnMdeRT4xzd4WOVsll6xdzv2UMgI8=";
+  };
+  npmRoot = "trackio/frontend";
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  preBuild = ''
+    pushd trackio/frontend
+    npm run build
+    popd
+  '';
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    gradio-client
+    huggingface-hub
+    numpy
+    orjson
+    pillow
+    python-multipart
+    starlette
+    tomli
+    uvicorn
+  ];
+
+  optional-dependencies = {
+    apple-gpu = [
+      psutil
+    ];
+    dev = [
+      playwright
+      pytest
+      pytest-playwright
+      ruff
+    ];
+    gpu = [
+      nvidia-ml-py
+      psutil
+    ];
+    mcp = [
+      mcp
+    ];
+    spaces = [
+      pyarrow
+    ];
+  };
+
+  pythonImportsCheck = [
+    "trackio"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A lightweight, local-first, and 🆓 experiment tracking library from Hugging Face";
+    homepage = "https://github.com/gradio-app/trackio";
+    changelog = "https://github.com/gradio-app/trackio/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 984026690e5e..beeaffe42fd1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19970,6 +19970,8 @@ self: super: with self; {
 
   tracerite = callPackage ../development/python-modules/tracerite { };
 
+  trackio = callPackage ../development/python-modules/trackio { };
+
   trackpy = callPackage ../development/python-modules/trackpy { };
 
   trafilatura = callPackage ../development/python-modules/trafilatura { };
