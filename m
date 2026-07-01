From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] esptool: move to python-modules
Date: Wed, 01 Jul 2026 10:27:24 +0000
Message-ID: <537354.patch.f6e197fcb929@nixpkgs.nixlore.dev>
In-Reply-To: <537354@nixpkgs.nixlore.dev>
References: <537354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537354/commits/f6e197fcb9295217b7c748774187b12d3db0542f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esptool/package.nix           | 125 +--------------
 .../python-modules/esptool/default.nix        | 149 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 152 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/development/python-modules/esptool/default.nix

diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
index 6480217bb0a1..69e21f562750 100644
--- a/pkgs/by-name/es/esptool/package.nix
+++ b/pkgs/by-name/es/esptool/package.nix
@@ -1,124 +1 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  softhsm,
-  installShellFiles,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "esptool";
-  version = "5.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "espressif";
-    repo = "esptool";
-    tag = "v${version}";
-    hash = "sha256-NRfXLf8u35/9RD1QxEuV06K3h030qXj5GM+QjvLC6FM=";
-  };
-
-  postPatch = ''
-    patchShebangs ci
-
-    substituteInPlace test/test_espsecure_hsm.py \
-      --replace-fail "/usr/lib/softhsm" "${lib.getLib softhsm}/lib/softhsm"
-  '';
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    bitstring
-    click
-    cryptography
-    intelhex
-    pyserial
-    pyyaml
-    reedsolo
-    rich-click
-  ];
-
-  optional-dependencies = with python3Packages; {
-    hsm = [ python-pkcs11 ];
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  postInstall = ''
-    rm -v $out/bin/*.py
-  ''
-  +
-    lib.strings.concatMapStrings
-      (
-        cmd:
-        # Unfortunately, espsecure and espefuse do not run in cross-compilation
-        lib.optionalString
-          (
-            python3Packages.stdenv.buildPlatform.canExecute python3Packages.stdenv.hostPlatform
-            || cmd == "esptool"
-          )
-          ''
-            installShellCompletion --cmd ${cmd} \
-              --bash <(_${lib.toUpper cmd}_COMPLETE=bash_source $out/bin/${cmd}) \
-              --zsh <(_${lib.toUpper cmd}_COMPLETE=zsh_source $out/bin/${cmd}) \
-              --fish <(_${lib.toUpper cmd}_COMPLETE=fish_source $out/bin/${cmd})
-          ''
-      )
-      [
-        "esptool"
-        "espsecure"
-        "espefuse"
-      ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      pyelftools
-      pytestCheckHook
-      requests
-      softhsm
-    ]
-    ++ lib.concatAttrValues optional-dependencies;
-
-  preCheck = ''
-    export PATH="$out/bin:$PATH"
-  '';
-
-  pytestFlags = [
-    "-m"
-    "host_test"
-  ];
-
-  disabledTests = [
-    # remove the deprecated .py entrypoints, because our wrapper tries to
-    # import esptool and finds esptool.py in $out/bin, which breaks.
-    "test_esptool_py"
-    "test_espefuse_py"
-    "test_espsecure_py"
-    "test_esp_rfc2217_server_py"
-  ];
-
-  postCheck = ''
-    export SOFTHSM2_CONF=$(mktemp)
-    echo "directories.tokendir = $(mktemp -d)" > "$SOFTHSM2_CONF"
-    ./ci/setup_softhsm2.sh
-
-    pytest test/test_espsecure_hsm.py
-  '';
-
-  meta = {
-    changelog = "https://github.com/espressif/esptool/blob/${src.tag}/CHANGELOG.md";
-    description = "ESP8266 and ESP32 serial bootloader utility";
-    homepage = "https://github.com/espressif/esptool";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      dotlambda
-    ];
-    platforms = with lib.platforms; linux ++ darwin;
-    mainProgram = "esptool";
-  };
-}
+{ python3Packages }: with python3Packages; toPythonApplication esptool
diff --git a/pkgs/development/python-modules/esptool/default.nix b/pkgs/development/python-modules/esptool/default.nix
new file mode 100644
index 000000000000..b4a539d91535
--- /dev/null
+++ b/pkgs/development/python-modules/esptool/default.nix
@@ -0,0 +1,149 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  installShellFiles,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  bitstring,
+  click,
+  cryptography,
+  intelhex,
+  pyserial,
+  pyyaml,
+  reedsolo,
+  rich-click,
+  softhsm,
+  python-pkcs11,
+
+  # check inputs
+  pyelftools,
+  pytestCheckHook,
+  requests,
+  pytest-rerunfailures,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "esptool";
+  version = "5.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esptool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NRfXLf8u35/9RD1QxEuV06K3h030qXj5GM+QjvLC6FM=";
+  };
+
+  postPatch = ''
+    patchShebangs ci
+
+    substituteInPlace test/test_espsecure_hsm.py \
+      --replace-fail "/usr/lib/softhsm" "${lib.getLib softhsm}/lib/softhsm"
+  '';
+
+  __structuredAttrs = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    bitstring
+    click
+    cryptography
+    intelhex
+    pyserial
+    pyyaml
+    reedsolo
+    rich-click
+  ];
+
+  optional-dependencies = {
+    hsm = [ python-pkcs11 ];
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    rm -v $out/bin/*.py
+  ''
+  +
+    lib.strings.concatMapStrings
+      (
+        cmd:
+        # Unfortunately, espsecure and espefuse do not run in cross-compilation
+        lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform || cmd == "esptool") ''
+          installShellCompletion --cmd ${cmd} \
+            --bash <(_${lib.toUpper cmd}_COMPLETE=bash_source $out/bin/${cmd}) \
+            --zsh <(_${lib.toUpper cmd}_COMPLETE=zsh_source $out/bin/${cmd}) \
+            --fish <(_${lib.toUpper cmd}_COMPLETE=fish_source $out/bin/${cmd})
+        ''
+      )
+      [
+        "esptool"
+        "espsecure"
+        "espefuse"
+        "esp_rfc2217_server"
+      ];
+
+  pythonImportsCheck = [
+    "esptool"
+    "espefuse"
+    "espsecure"
+    "esp_rfc2217_server"
+  ];
+
+  nativeCheckInputs = [
+    pyelftools
+    pytestCheckHook
+    pytest-rerunfailures
+    requests
+    softhsm
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  pytestFlags = [
+    "-m"
+    "host_test"
+  ];
+
+  disabledTests = [
+    # remove the deprecated .py entrypoints, because our wrapper tries to
+    # import esptool and finds esptool.py in $out/bin, which breaks.
+    "test_esptool_py"
+    "test_espefuse_py"
+    "test_espsecure_py"
+    "test_esp_rfc2217_server_py"
+  ];
+
+  postCheck = ''
+    export SOFTHSM2_CONF=$(mktemp)
+    echo "directories.tokendir = $(mktemp -d)" > "$SOFTHSM2_CONF"
+    ./ci/setup_softhsm2.sh
+
+    pytest test/test_espsecure_hsm.py
+  '';
+
+  meta = {
+    changelog = "https://github.com/espressif/esptool/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "ESP8266 and ESP32 serial bootloader utility";
+    homepage = "https://github.com/espressif/esptool";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      dotlambda
+    ];
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "esptool";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a86fd4280ecd..c7d5be8230a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5198,6 +5198,8 @@ self: super: with self; {
 
   esprima = callPackage ../development/python-modules/esprima { };
 
+  esptool = callPackage ../development/python-modules/esptool { };
+
   essent-dynamic-pricing = callPackage ../development/python-modules/essent-dynamic-pricing { };
 
   essentials = callPackage ../development/python-modules/essentials { };
