From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] esphome: move to python-modules
Date: Wed, 01 Jul 2026 10:27:20 +0000
Message-ID: <537354.patch.3f1449787ec9@nixpkgs.nixlore.dev>
In-Reply-To: <537354@nixpkgs.nixlore.dev>
References: <537354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537354/commits/3f1449787ec909a867cbde1aeb10663fb32caf3e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for packaging the new device builder.
---
 pkgs/by-name/es/esphome/dashboard.nix         |  60 ----
 .../esp32-post-build-esptool-reference.patch  |  13 -
 pkgs/by-name/es/esphome/package.nix           | 223 +--------------
 .../esphome/platformio-binary-reference.patch |  13 -
 pkgs/by-name/es/esphome/update.nix            |  33 ---
 .../python-modules/esphome/dashboard.nix      |  60 ++++
 .../python-modules/esphome/default.nix        | 266 ++++++++++++++++++
 .../esp32-post-build-esptool-reference.patch  |  13 +
 .../esphome/platformio-binary-reference.patch |  13 +
 .../python-modules/esphome/update.nix         |  33 +++
 pkgs/top-level/python-packages.nix            |   2 +
 11 files changed, 388 insertions(+), 341 deletions(-)
 delete mode 100644 pkgs/by-name/es/esphome/dashboard.nix
 delete mode 100644 pkgs/by-name/es/esphome/esp32-post-build-esptool-reference.patch
 delete mode 100644 pkgs/by-name/es/esphome/platformio-binary-reference.patch
 delete mode 100644 pkgs/by-name/es/esphome/update.nix
 create mode 100644 pkgs/development/python-modules/esphome/dashboard.nix
 create mode 100644 pkgs/development/python-modules/esphome/default.nix
 create mode 100644 pkgs/development/python-modules/esphome/esp32-post-build-esptool-reference.patch
 create mode 100644 pkgs/development/python-modules/esphome/platformio-binary-reference.patch
 create mode 100644 pkgs/development/python-modules/esphome/update.nix

diff --git a/pkgs/by-name/es/esphome/dashboard.nix b/pkgs/by-name/es/esphome/dashboard.nix
deleted file mode 100644
index 180acf1ef55c..000000000000
--- a/pkgs/by-name/es/esphome/dashboard.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchNpmDeps,
-
-  # build-system
-  setuptools,
-  nodejs,
-  npmHooks,
-
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "esphome-dashboard";
-  version = "20260425.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "esphome";
-    repo = "dashboard";
-    tag = finalAttrs.version;
-    hash = "sha256-OhvRPIvytLmWkIvO45arikC3+7WCTdsEOwswuSAx0XA=";
-  };
-
-  npmDeps = fetchNpmDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-L6tKhijTFAvQwhBBl5Wk6xzI2dtDI6IYfCkiKX75Pvc=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [
-    nodejs
-    npmHooks.npmConfigHook
-  ];
-
-  postPatch = ''
-    # https://github.com/esphome/dashboard/pull/639
-    patchShebangs script/build
-  '';
-
-  preBuild = ''
-    script/build
-  '';
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "esphome_dashboard"
-  ];
-
-  meta = {
-    description = "ESPHome dashboard";
-    homepage = "https://esphome.io/";
-    license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-})
diff --git a/pkgs/by-name/es/esphome/esp32-post-build-esptool-reference.patch b/pkgs/by-name/es/esphome/esp32-post-build-esptool-reference.patch
deleted file mode 100644
index 6f323145e85f..000000000000
--- a/pkgs/by-name/es/esphome/esp32-post-build-esptool-reference.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/esphome/components/esp32/post_build.py.script b/esphome/components/esp32/post_build.py.script
-index c99521423..e29821d7e 100644
---- a/esphome/components/esp32/post_build.py.script
-+++ b/esphome/components/esp32/post_build.py.script
-@@ -88,8 +88,6 @@ def merge_factory_bin(source, target, env):
-     output_path = firmware_path.with_suffix(".factory.bin")
-     python_exe = f'"{env.subst("$PYTHONEXE")}"'
-     cmd = [
--        python_exe,
--        "-m",
-         "esptool",
-         "--chip",
-         chip,
diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 9a69084ffd7a..3fef1ecc5cc2 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -1,222 +1 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  python3Packages,
-  fetchFromGitHub,
-  installShellFiles,
-  platformio,
-  esptool,
-  git,
-  versionCheckHook,
-  nixosTests,
-}:
-
-let
-  python = python3Packages.python.override {
-    self = python;
-    packageOverrides = self: super: {
-      esphome-dashboard = self.callPackage ./dashboard.nix { };
-
-      paho-mqtt = super.paho-mqtt.overridePythonAttrs (oldAttrs: rec {
-        version = "1.6.1";
-        src = fetchFromGitHub {
-          inherit (oldAttrs.src) owner repo;
-          tag = "v${version}";
-          hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
-        };
-        build-system = with self; [ setuptools ];
-        doCheck = false;
-      });
-    };
-  };
-in
-python.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "esphome";
-  version = "2026.6.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "esphome";
-    repo = "esphome";
-    tag = finalAttrs.version;
-    hash = "sha256-h7aMPSXmIUutCGMoZlE3Z1wX2xNxdmZsHfBllcFHBHc=";
-  };
-
-  patches = [
-    # Use the esptool executable directly in the ESP32 post build script, that
-    # gets executed by platformio. This is required, because platformio uses its
-    # own python environment through `python -m esptool` and then fails to find
-    # the esptool library.
-    ./esp32-post-build-esptool-reference.patch
-    # Call the platformio binary directly instead of `python -m
-    # esphome.platformio_runner`, which tries to import platformio as a Python
-    # module.
-    ./platformio-binary-reference.patch
-  ];
-
-  build-system = with python.pkgs; [
-    setuptools
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  pythonRelaxDeps = true;
-
-  pythonRemoveDeps = [
-    "esptool"
-    "platformio"
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==82.0.1" "setuptools" \
-      --replace-fail "wheel>=0.43,<0.48" "wheel"
-  '';
-
-  # Remove esptool and platformio from requirements
-  env.ESPHOME_USE_SUBPROCESS = "";
-
-  dependencies = with python.pkgs; [
-    aioesphomeapi
-    argcomplete
-    bleak
-    cairosvg
-    click
-    colorama
-    cryptography
-    esphome-dashboard
-    esphome-glyphsets
-    freetype-py
-    icmplib
-    jinja2
-    paho-mqtt
-    pillow
-    platformio
-    puremagic
-    py7zr
-    pyparsing
-    pyserial
-    pyyaml
-    requests
-    resvg-py
-    ruamel-yaml
-    smpclient
-    tornado
-    tzdata
-    tzlocal
-    voluptuous
-    zeroconf
-  ];
-
-  makeWrapperArgs = [
-    # platformio is used in esphome/platformio_api.py
-    # esptool is used in esphome/__main__.py
-    # git is used in esphome/git.py
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        platformio
-        esptool
-        git
-      ]
-    }"
-    # The dashboard requires esphome to be importable
-    # dependencies are added to show better error messages
-    "--prefix PYTHONPATH : $out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}"
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc ]}"
-    "--set ESPHOME_USE_SUBPROCESS ''"
-    # https://github.com/NixOS/nixpkgs/issues/362193
-    "--set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION 'python'"
-  ];
-
-  # Needed for tests
-  __darwinAllowLocalNetworking = true;
-
-  nativeCheckInputs =
-    with python.pkgs;
-    [
-      hypothesis
-      mock
-      pytest-asyncio
-      pytest-cov-stub
-      pytest-mock
-      pytestCheckHook
-    ]
-    ++ [
-      git
-      versionCheckHook
-    ];
-
-  disabledTestPaths = [
-    # platformio builds; requires networking for dependency resolution
-    "tests/integration"
-
-    # tries to dynamically patch platformio module
-    "tests/unit_tests/test_writer.py"
-    "tests/unit_tests/test_espidf_component.py"
-  ];
-
-  preCheck = ''
-    export PATH=$PATH:$out/bin
-  '';
-
-  postInstall =
-    let
-      argcomplete = lib.getExe' python.pkgs.argcomplete "register-python-argcomplete";
-    in
-    ''
-      installShellCompletion --cmd esphome \
-        --bash <(${argcomplete} --shell bash esphome) \
-        --zsh <(${argcomplete} --shell zsh esphome) \
-        --fish <(${argcomplete} --shell fish esphome)
-    '';
-
-  doInstallCheck = true;
-
-  disabledTests = [
-    # tries to import platformio, which is wrapped in an fhsenv
-    "test_clean_build"
-    "test_clean_build_empty_cache_dir"
-    "test_clean_all"
-    "test_clean_all_partial_exists"
-    # tries to use esptool, which is wrapped in an fhsenv
-    "test_upload_using_esptool_passes_crystal_callback"
-    "test_upload_using_esptool_path_conversion"
-    "test_upload_using_esptool_skips_missing_extra_flash_images"
-    "test_upload_using_esptool_with_file_path"
-    # AssertionError: Expected 'run_external_command' to have been called once. Called 0 times.
-    "test_run_platformio_cli_sets_environment_variables"
-    # Expects a full git clone
-    "test_clang_tidy_mode_full_scan"
-    "test_clang_tidy_mode_targeted_scan"
-    # Patched to run platformio without the esphome wrapper
-    "test_run_platformio_cli_strips_win_long_path_prefix"
-    "test_run_platformio_cli_does_not_set_pythonexepath_without_strip"
-    "test_patch_file_downloader_recovers_against_real_server"
-  ];
-
-  passthru = {
-    dashboard = python.pkgs.esphome-dashboard;
-    updateScript = callPackage ./update.nix { };
-    tests = { inherit (nixosTests) esphome; };
-  };
-
-  meta = {
-    changelog = "https://github.com/esphome/esphome/releases/tag/${finalAttrs.src.tag}";
-    description = "Make creating custom firmwares for ESP32/ESP8266 super easy";
-    homepage = "https://esphome.io/";
-    license = with lib.licenses; [
-      mit # The C++/runtime codebase of the ESPHome project (file extensions .c, .cpp, .h, .hpp, .tcc, .ino)
-      gpl3Only # The python codebase and all other parts of this codebase
-    ];
-    maintainers = with lib.maintainers; [
-      hexa
-      picnoir
-      thanegill
-      karlbeecken
-    ];
-    mainProgram = "esphome";
-  };
-})
+{ python3Packages }: with python3Packages; toPythonApplication esphome
diff --git a/pkgs/by-name/es/esphome/platformio-binary-reference.patch b/pkgs/by-name/es/esphome/platformio-binary-reference.patch
deleted file mode 100644
index f67c87790d11..000000000000
--- a/pkgs/by-name/es/esphome/platformio-binary-reference.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/esphome/platformio/toolchain.py b/esphome/platformio/toolchain.py
-index 073e134ac4..2dfa523ddc 100644
---- a/esphome/platformio/toolchain.py
-+++ b/esphome/platformio/toolchain.py
-@@ -64,7 +64,7 @@ def run_platformio_cli(*args, **kwargs) -> str | int:
-         # a user-provided value (or the unmodified path on platforms that
-         # don't need the strip).
-         os.environ["PYTHONEXEPATH"] = python_exe
--    cmd = [python_exe, "-m", "esphome.platformio.runner"] + list(args)
-+    cmd = ["platformio"] + list(args)
- 
-     return run_external_process(*cmd, **kwargs)
- 
diff --git a/pkgs/by-name/es/esphome/update.nix b/pkgs/by-name/es/esphome/update.nix
deleted file mode 100644
index 7d264259ebf9..000000000000
--- a/pkgs/by-name/es/esphome/update.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  writeShellScript,
-  lib,
-  curl,
-  jq,
-  git,
-  gnugrep,
-  gnused,
-  nix-update,
-}:
-
-writeShellScript "update-esphome" ''
-  PATH=${
-    lib.makeBinPath [
-      curl
-      gnugrep
-      gnused
-      jq
-      git
-      nix-update
-    ]
-  }
-
-  LATEST=$(curl https://api.github.com/repos/esphome/esphome/releases/latest | jq -r '.name')
-  echo "Latest version: $LATEST"
-
-  DASHBOARD_VERSION=$(curl https://raw.githubusercontent.com/esphome/esphome/$LATEST/requirements.txt | \
-    grep "esphome-dashboard==" | sed "s/.*=//")
-  echo "Dashboard version: $DASHBOARD_VERSION"
-
-  nix-update esphome.dashboard --version $DASHBOARD_VERSION
-  nix-update esphome --version $LATEST
-''
diff --git a/pkgs/development/python-modules/esphome/dashboard.nix b/pkgs/development/python-modules/esphome/dashboard.nix
new file mode 100644
index 000000000000..180acf1ef55c
--- /dev/null
+++ b/pkgs/development/python-modules/esphome/dashboard.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+
+  # build-system
+  setuptools,
+  nodejs,
+  npmHooks,
+
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "esphome-dashboard";
+  version = "20260425.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "esphome";
+    repo = "dashboard";
+    tag = finalAttrs.version;
+    hash = "sha256-OhvRPIvytLmWkIvO45arikC3+7WCTdsEOwswuSAx0XA=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-L6tKhijTFAvQwhBBl5Wk6xzI2dtDI6IYfCkiKX75Pvc=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  postPatch = ''
+    # https://github.com/esphome/dashboard/pull/639
+    patchShebangs script/build
+  '';
+
+  preBuild = ''
+    script/build
+  '';
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "esphome_dashboard"
+  ];
+
+  meta = {
+    description = "ESPHome dashboard";
+    homepage = "https://esphome.io/";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
new file mode 100644
index 000000000000..395d41f366c0
--- /dev/null
+++ b/pkgs/development/python-modules/esphome/default.nix
@@ -0,0 +1,266 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  buildPythonPackage,
+  fetchFromGitHub,
+  installShellFiles,
+  git,
+  versionCheckHook,
+  nixosTests,
+
+  # dependencies
+  aioesphomeapi,
+  argcomplete,
+  bleak,
+  cairosvg,
+  click,
+  colorama,
+  cryptography,
+  esphome-glyphsets,
+  esptool,
+  freetype-py,
+  icmplib,
+  jinja2,
+  paho-mqtt,
+  pillow,
+  platformio,
+  platformio-core,
+  puremagic,
+  py7zr,
+  pyparsing,
+  pyserial,
+  pyyaml,
+  requests,
+  resvg-py,
+  ruamel-yaml,
+  smpclient,
+  tornado,
+  tzdata,
+  tzlocal,
+  voluptuous,
+  zeroconf,
+
+  # check inputs
+  hypothesis,
+  mock,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-mock,
+  pytestCheckHook,
+
+  # build-system
+  setuptools,
+
+  python,
+}:
+
+let
+  # NOTE 2026-06-25: Legacy dashboard will be removed in next major release after 2026.6.x
+  esphome-dashboard = callPackage ./dashboard.nix { };
+
+  paho-mqtt' = paho-mqtt.overridePythonAttrs (oldAttrs: rec {
+    version = "1.6.1";
+    src = fetchFromGitHub {
+      inherit (oldAttrs.src) owner repo;
+      tag = "v${version}";
+      hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
+    };
+    build-system = [ setuptools ];
+    doCheck = false;
+  });
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "esphome";
+  version = "2026.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "esphome";
+    repo = "esphome";
+    tag = finalAttrs.version;
+    hash = "sha256-h7aMPSXmIUutCGMoZlE3Z1wX2xNxdmZsHfBllcFHBHc=";
+  };
+
+  patches = [
+    # Use the esptool executable directly in the ESP32 post build script, that
+    # gets executed by platformio. This is required, because platformio uses its
+    # own python environment through `python -m esptool` and then fails to find
+    # the esptool library.
+    ./esp32-post-build-esptool-reference.patch
+    # Call the platformio binary directly instead of `python -m
+    # esphome.platformio_runner`, which tries to import platformio as a Python
+    # module.
+    ./platformio-binary-reference.patch
+  ];
+
+  # our Python version needs to match the one used in the platformio-core override
+  disabled = python.pythonVersion != platformio-core.python.pythonVersion;
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    argcomplete
+  ];
+
+  pythonRelaxDeps = true;
+
+  pythonRemoveDeps = [
+    "esptool"
+    "platformio"
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==82.0.1" "setuptools" \
+      --replace-fail "wheel>=0.43,<0.48" "wheel"
+  '';
+
+  # Remove esptool and platformio from requirements
+  env.ESPHOME_USE_SUBPROCESS = "";
+
+  dependencies = [
+    aioesphomeapi
+    argcomplete
+    bleak
+    cairosvg
+    click
+    colorama
+    cryptography
+    esphome-dashboard
+    esphome-glyphsets
+    freetype-py
+    icmplib
+    jinja2
+    paho-mqtt'
+    pillow
+    platformio
+    puremagic
+    py7zr
+    pyparsing
+    pyserial
+    pyyaml
+    requests
+    resvg-py
+    ruamel-yaml
+    smpclient
+    tornado
+    tzdata
+    tzlocal
+    voluptuous
+    zeroconf
+  ];
+
+  makeWrapperArgs = [
+    # platformio is used in esphome/platformio_api.py
+    # esptool is used in esphome/__main__.py
+    # git is used in esphome/git.py
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        platformio
+        esptool
+        git
+      ]
+    }"
+    # The dashboard requires esphome to be importable
+    # dependencies are added to show better error messages
+    "--prefix PYTHONPATH : $out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}"
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc ]}"
+    "--set ESPHOME_USE_SUBPROCESS ''"
+    # https://github.com/NixOS/nixpkgs/issues/362193
+    "--set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION 'python'"
+  ];
+
+  # Needed for tests
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    hypothesis
+    mock
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-mock
+    pytestCheckHook
+    git
+    versionCheckHook
+  ];
+
+  disabledTestPaths = [
+    # platformio builds; requires networking for dependency resolution
+    "tests/integration"
+
+    # tries to dynamically patch platformio module
+    "tests/unit_tests/test_writer.py"
+    "tests/unit_tests/test_espidf_component.py"
+  ];
+
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+  '';
+
+  postInstall =
+    let
+      register-python-argcomplete = lib.getExe' argcomplete "register-python-argcomplete";
+    in
+    ''
+      installShellCompletion --cmd esphome \
+        --bash <(${register-python-argcomplete} -s bash $out/bin/esphome) \
+        --fish <(${register-python-argcomplete} -s fish $out/bin/esphome) \
+        --zsh <(${register-python-argcomplete} -s zsh $out/bin/esphome)
+    '';
+
+  doInstallCheck = true;
+
+  disabledTests = [
+    # tries to import platformio, which is wrapped in an fhsenv
+    "test_clean_build"
+    "test_clean_build_empty_cache_dir"
+    "test_clean_all"
+    "test_clean_all_partial_exists"
+    # tries to use esptool, which is wrapped in an fhsenv
+    "test_upload_using_esptool_passes_crystal_callback"
+    "test_upload_using_esptool_path_conversion"
+    "test_upload_using_esptool_skips_missing_extra_flash_images"
+    "test_upload_using_esptool_with_file_path"
+    # AssertionError: Expected 'run_external_command' to have been called once. Called 0 times.
+    "test_run_platformio_cli_sets_environment_variables"
+    # Expects a full git clone
+    "test_clang_tidy_mode_full_scan"
+    "test_clang_tidy_mode_targeted_scan"
+    # Patched to run platformio without the esphome wrapper
+    "test_run_platformio_cli_strips_win_long_path_prefix"
+    "test_run_platformio_cli_does_not_set_pythonexepath_without_strip"
+    "test_patch_file_downloader_recovers_against_real_server"
+  ];
+
+  pythonImportsCheck = [
+    "esphome"
+  ];
+
+  passthru = {
+    dashboard = esphome-dashboard;
+    updateScript = callPackage ./update.nix { };
+    tests = { inherit (nixosTests) esphome; };
+  };
+
+  meta = {
+    changelog = "https://github.com/esphome/esphome/releases/tag/${finalAttrs.src.tag}";
+    description = "Make creating custom firmwares for ESP32/ESP8266 super easy";
+    homepage = "https://esphome.io/";
+    license = with lib.licenses; [
+      mit # The C++/runtime codebase of the ESPHome project (file extensions .c, .cpp, .h, .hpp, .tcc, .ino)
+      gpl3Only # The python codebase and all other parts of this codebase
+    ];
+    maintainers = with lib.maintainers; [
+      hexa
+      picnoir
+      thanegill
+      karlbeecken
+    ];
+    mainProgram = "esphome";
+  };
+})
diff --git a/pkgs/development/python-modules/esphome/esp32-post-build-esptool-reference.patch b/pkgs/development/python-modules/esphome/esp32-post-build-esptool-reference.patch
new file mode 100644
index 000000000000..6f323145e85f
--- /dev/null
+++ b/pkgs/development/python-modules/esphome/esp32-post-build-esptool-reference.patch
@@ -0,0 +1,13 @@
+diff --git a/esphome/components/esp32/post_build.py.script b/esphome/components/esp32/post_build.py.script
+index c99521423..e29821d7e 100644
+--- a/esphome/components/esp32/post_build.py.script
++++ b/esphome/components/esp32/post_build.py.script
+@@ -88,8 +88,6 @@ def merge_factory_bin(source, target, env):
+     output_path = firmware_path.with_suffix(".factory.bin")
+     python_exe = f'"{env.subst("$PYTHONEXE")}"'
+     cmd = [
+-        python_exe,
+-        "-m",
+         "esptool",
+         "--chip",
+         chip,
diff --git a/pkgs/development/python-modules/esphome/platformio-binary-reference.patch b/pkgs/development/python-modules/esphome/platformio-binary-reference.patch
new file mode 100644
index 000000000000..f67c87790d11
--- /dev/null
+++ b/pkgs/development/python-modules/esphome/platformio-binary-reference.patch
@@ -0,0 +1,13 @@
+diff --git a/esphome/platformio/toolchain.py b/esphome/platformio/toolchain.py
+index 073e134ac4..2dfa523ddc 100644
+--- a/esphome/platformio/toolchain.py
++++ b/esphome/platformio/toolchain.py
+@@ -64,7 +64,7 @@ def run_platformio_cli(*args, **kwargs) -> str | int:
+         # a user-provided value (or the unmodified path on platforms that
+         # don't need the strip).
+         os.environ["PYTHONEXEPATH"] = python_exe
+-    cmd = [python_exe, "-m", "esphome.platformio.runner"] + list(args)
++    cmd = ["platformio"] + list(args)
+ 
+     return run_external_process(*cmd, **kwargs)
+ 
diff --git a/pkgs/development/python-modules/esphome/update.nix b/pkgs/development/python-modules/esphome/update.nix
new file mode 100644
index 000000000000..7d264259ebf9
--- /dev/null
+++ b/pkgs/development/python-modules/esphome/update.nix
@@ -0,0 +1,33 @@
+{
+  writeShellScript,
+  lib,
+  curl,
+  jq,
+  git,
+  gnugrep,
+  gnused,
+  nix-update,
+}:
+
+writeShellScript "update-esphome" ''
+  PATH=${
+    lib.makeBinPath [
+      curl
+      gnugrep
+      gnused
+      jq
+      git
+      nix-update
+    ]
+  }
+
+  LATEST=$(curl https://api.github.com/repos/esphome/esphome/releases/latest | jq -r '.name')
+  echo "Latest version: $LATEST"
+
+  DASHBOARD_VERSION=$(curl https://raw.githubusercontent.com/esphome/esphome/$LATEST/requirements.txt | \
+    grep "esphome-dashboard==" | sed "s/.*=//")
+  echo "Dashboard version: $DASHBOARD_VERSION"
+
+  nix-update esphome.dashboard --version $DASHBOARD_VERSION
+  nix-update esphome --version $LATEST
+''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3cb3778fdd7..a86fd4280ecd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5190,6 +5190,8 @@ self: super: with self; {
 
   esper = callPackage ../development/python-modules/esper { };
 
+  esphome = callPackage ../development/python-modules/esphome { };
+
   esphome-dashboard-api = callPackage ../development/python-modules/esphome-dashboard-api { };
 
   esphome-glyphsets = callPackage ../development/python-modules/esphome-glyphsets { };
