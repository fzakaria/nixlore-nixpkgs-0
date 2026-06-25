From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome-device-builder: init at 1.6.1
Date: Thu, 25 Jun 2026 13:58:36 +0000
Message-ID: <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285/commits/97581f4d142c2c990ea3e0a7acb0547d5afa78bd
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/esphome-device-builder/frontend.nix    |  54 +++++++
 .../es/esphome-device-builder/package.nix     | 144 ++++++++++++++++++
 .../es/esphome-device-builder/update.nix      |  34 +++++
 3 files changed, 232 insertions(+)
 create mode 100644 pkgs/by-name/es/esphome-device-builder/frontend.nix
 create mode 100644 pkgs/by-name/es/esphome-device-builder/package.nix
 create mode 100644 pkgs/by-name/es/esphome-device-builder/update.nix

diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
new file mode 100644
index 000000000000..e4c68ecffd1f
--- /dev/null
+++ b/pkgs/by-name/es/esphome-device-builder/frontend.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  nodejs,
+  fetchNpmDeps,
+  npmHooks,
+  pyprojectVersionPatchHook,
+  setuptools,
+  meta,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "esphome-device-builder-frontend";
+  version = "0.1.251";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "esphome";
+    repo = "device-builder-frontend";
+    tag = finalAttrs.version;
+    hash = "sha256-lt7uDtoKcymm5wWygS44ff6TmSs1lPM1WdbygsEHcUc=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-JDpUk/aEgPpx8X2AuPlm7rCpvfOX0vfLHpSDlBRN/5o=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  preBuild = ''
+    npm run build
+  '';
+
+  pythonImportsCheck = [
+    "esphome_device_builder_frontend"
+  ];
+
+  meta = meta // {
+    description = "Frontend for the ESPHome Device Builder";
+    homepage = "https://github.com/esphome/device-builder-frontend";
+    changelog = "https://github.com/esphome/device-builder/releases/tag/${finalAttrs.src.tag}";
+  };
+})
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
new file mode 100644
index 000000000000..1a8dfbfae2d4
--- /dev/null
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  callPackage,
+  python3Packages,
+  fetchFromGitHub,
+  gitMinimal,
+  versionCheckHook,
+  esptool,
+  esphome,
+}:
+
+let
+  meta = {
+    description = "ESPHome Device Builder Dashboard";
+    homepage = "https://esphome.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      tmarkus
+      karlbeecken
+    ];
+    mainProgram = "esphome-device-builder";
+  };
+
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      esphome = self.toPythonModule esphome;
+      esphome-device-builder-frontend = self.callPackage ./frontend.nix {
+        inherit meta;
+      };
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
+  pname = "esphome-device-builder";
+  version = "1.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "esphome";
+    repo = "device-builder";
+    tag = finalAttrs.version;
+    hash = "sha256-vzHG5nsECN3qAwpDGcELf9adgGiebr99pcdDqet79s4=";
+  };
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = with pythonPackages; [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = with pythonPackages; [
+    setuptools
+  ];
+
+  dependencies = with pythonPackages; [
+    esphome
+    esphome-device-builder-frontend
+
+    aiohttp
+    aiohttp-asyncmdnsresolver
+    colorlog
+    cryptography
+    fnv-hash-fast
+    ifaddr
+    icmplib
+    mashumaro
+    orjson
+    pyyaml
+    ruamel-yaml
+    voluptuous
+  ];
+
+  nativeCheckInputs = with pythonPackages; [
+    versionCheckHook
+    pytestCheckHook
+    pytest-aiohttp
+    pytest-codspeed
+    pytest-cov-stub
+    pytest-timeout
+    pytest-xdist
+    blockbuster
+  ];
+
+  postPatch = ''
+    substituteInPlace esphome_device_builder/controllers/firmware/helpers.py \
+      --replace-fail 'list(_find_sibling_cli("esphome"))' '["${lib.getExe pythonPackages.esphome}"]' \
+      --replace-fail 'list(_find_sibling_cli("esptool"))' '["${lib.getExe esptool}"]'
+
+    substituteInPlace esphome_device_builder/controllers/version_history/git_repo.py \
+      --replace-fail 'shutil.which("git")' '"${lib.getExe gitMinimal}"'
+
+    substituteInPlace tests/controllers/version_history/test_git_repo.py \
+      --replace-fail 'shutil.which("git")' '"${lib.getExe gitMinimal}"'
+    substituteInPlace tests/test_editor_controller.py \
+      --replace-fail 'controller._esphome_cmd = ["esphome"]' 'controller._esphome_cmd = ["${lib.getExe pythonPackages.esphome}"]'
+  '';
+
+  # Needed for tests
+  __darwinAllowLocalNetworking = true;
+
+  pytestFlags = [
+    "--timeout=30"
+  ];
+
+  disabledTestPaths = [
+    # presumably fails due to required network access to download LibreTiny
+    "tests/e2e/slow/boards/test_create_all_boards.py"
+  ];
+
+  disabledTests = [
+    # tests that try to access GitHub
+    "test_esp_idf_compile_download_round_trip"
+    "test_libretiny_bk7231n_compile_download_round_trip"
+
+    # timeout
+    "test_get_component_bodies_returns_full_batch_larger_than_cache"
+
+    # failed tests due to patched esphome location
+    "test_find_esphome_cmd_prefers_sibling_binary_when_present"
+    "test_find_esphome_cmd_falls_back_to_python_dash_m"
+    "test_find_esphome_cmd_does_not_substitute_sibling_python"
+    "test_find_esphome_cmd_picks_bare_esphome_on_posix"
+
+    # failed tests due to patched git location
+    "test_disabled_when_no_git"
+    "test_missing_git_binary_disables_feature"
+
+    # failed tests due to patched esptool location
+    "test_find_esptool_cmd_prefers_sibling_script"
+    "test_find_esptool_cmd_falls_back_to_python_dash_m"
+
+    # TOOD: requires patching the device state monitor
+    "test_start_logs_ping_count_at_debug"
+  ];
+
+  passthru = {
+    frontend = pythonPackages.esphome-device-builder-frontend;
+    updateScript = callPackage ./update.nix { };
+  };
+
+  meta = meta // {
+    changelog = "https://github.com/esphome/device-builder/releases/tag/${finalAttrs.src.tag}";
+  };
+})
diff --git a/pkgs/by-name/es/esphome-device-builder/update.nix b/pkgs/by-name/es/esphome-device-builder/update.nix
new file mode 100644
index 000000000000..9b23c064ed2d
--- /dev/null
+++ b/pkgs/by-name/es/esphome-device-builder/update.nix
@@ -0,0 +1,34 @@
+{
+  writeShellScript,
+  lib,
+  curl,
+  git,
+  jq,
+  yq,
+  nix-update,
+}:
+
+writeShellScript "update-esphome-device-builder" ''
+  set -euo pipefail
+
+  PATH=${
+    lib.makeBinPath [
+      curl
+      git
+      jq
+      yq
+      nix-update
+    ]
+  }
+
+  LATEST=$(curl https://api.github.com/repos/esphome/device-builder/releases/latest | jq -r '.name')
+  echo "Latest version: $LATEST"
+
+  FRONTEND_VERSION=$(curl https://raw.githubusercontent.com/esphome/device-builder/$LATEST/pyproject.toml | \
+    tomlq -r '.project.dependencies|.[]|select(startswith("esphome-device-builder-frontend"))|match("[0-9.]+").string')
+
+  echo "Frontend version: $FRONTEND_VERSION"
+
+  nix-update esphome-device-builder.frontend --version $FRONTEND_VERSION
+  nix-update esphome-device-builder --version $LATEST
+''
