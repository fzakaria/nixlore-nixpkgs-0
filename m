From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformioPackages: move packages inside to top-level
Date: Tue, 26 Aug 2025 17:17:10 +0000
Message-ID: <437191.patch.2e074e65372a@nixpkgs.nixlore.dev>
In-Reply-To: <437191@nixpkgs.nixlore.dev>
References: <437191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437191/commits/2e074e65372aa6dce545e62354142a9165fb5801
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/platformio-chrootenv/package.nix       |  51 ++++
 ...uilder-prioritize-python-env-in-path.patch |  11 +
 .../pl/platformio-core/interpreter.patch      |  22 ++
 .../missing-udev-rules-nixos.patch            |  12 +
 pkgs/by-name/pl/platformio-core/package.nix   | 230 ++++++++++++++++++
 .../use-local-spdx-license-list.patch         |  17 ++
 ...uilder-prioritize-python-env-in-path.patch |  11 -
 .../embedded/platformio/chrootenv.nix         |  51 ----
 pkgs/development/embedded/platformio/core.nix | 230 ------------------
 .../embedded/platformio/default.nix           |  13 -
 .../embedded/platformio/interpreter.patch     |  22 --
 .../platformio/missing-udev-rules-nixos.patch |  12 -
 .../use-local-spdx-license-list.patch         |  17 --
 pkgs/top-level/aliases.nix                    |   6 +
 pkgs/top-level/all-packages.nix               |   8 +-
 pkgs/top-level/packages-config.nix            |   1 -
 16 files changed, 350 insertions(+), 364 deletions(-)
 create mode 100644 pkgs/by-name/pl/platformio-chrootenv/package.nix
 create mode 100644 pkgs/by-name/pl/platformio-core/builder-prioritize-python-env-in-path.patch
 create mode 100644 pkgs/by-name/pl/platformio-core/interpreter.patch
 create mode 100644 pkgs/by-name/pl/platformio-core/missing-udev-rules-nixos.patch
 create mode 100644 pkgs/by-name/pl/platformio-core/package.nix
 create mode 100644 pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch
 delete mode 100644 pkgs/development/embedded/platformio/builder-prioritize-python-env-in-path.patch
 delete mode 100644 pkgs/development/embedded/platformio/chrootenv.nix
 delete mode 100644 pkgs/development/embedded/platformio/core.nix
 delete mode 100644 pkgs/development/embedded/platformio/default.nix
 delete mode 100644 pkgs/development/embedded/platformio/interpreter.patch
 delete mode 100644 pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
 delete mode 100644 pkgs/development/embedded/platformio/use-local-spdx-license-list.patch

diff --git a/pkgs/by-name/pl/platformio-chrootenv/package.nix b/pkgs/by-name/pl/platformio-chrootenv/package.nix
new file mode 100644
index 000000000000..870ce06d0ede
--- /dev/null
+++ b/pkgs/by-name/pl/platformio-chrootenv/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildFHSEnv,
+  platformio-core,
+}:
+
+let
+  pio-pkgs =
+    pkgs:
+    let
+      inherit (platformio-core) python;
+    in
+    (with pkgs; [
+      platformio-core
+      zlib
+      git
+      xdg-user-dirs
+      ncurses
+      udev
+    ])
+    ++ (with python.pkgs; [
+      python
+      setuptools
+      pip
+      bottle
+    ]);
+
+in
+buildFHSEnv {
+  pname = "platformio";
+  inherit (platformio-core) version;
+
+  targetPkgs = pio-pkgs;
+  # disabled temporarily because fastdiff no longer support 32bit
+  # multiPkgs = pio-pkgs;
+
+  meta = with lib; {
+    description = "Open source ecosystem for IoT development";
+    homepage = "https://platformio.org";
+    maintainers = with maintainers; [ mog ];
+    license = licenses.asl20;
+    platforms = with platforms; linux;
+  };
+
+  extraInstallCommands = ''
+    ln -s $out/bin/platformio $out/bin/pio
+    ln -s ${platformio-core.udev}/lib $out/lib
+  '';
+
+  runScript = "platformio";
+}
diff --git a/pkgs/by-name/pl/platformio-core/builder-prioritize-python-env-in-path.patch b/pkgs/by-name/pl/platformio-core/builder-prioritize-python-env-in-path.patch
new file mode 100644
index 000000000000..f9e60ce91a20
--- /dev/null
+++ b/pkgs/by-name/pl/platformio-core/builder-prioritize-python-env-in-path.patch
@@ -0,0 +1,11 @@
+--- a/platformio/builder/main.py
++++ b/platformio/builder/main.py
+@@ -46,6 +46,8 @@ clivars.AddVariables(
+     ("PROGRAM_ARGS",),
+ )
+ 
++os.environ["PATH"] = os.pathsep.join([os.path.dirname(get_pythonexe_path()), os.environ.get("PATH")])
++
+ DEFAULT_ENV_OPTIONS = dict(
+     tools=[
+         "ar",
diff --git a/pkgs/by-name/pl/platformio-core/interpreter.patch b/pkgs/by-name/pl/platformio-core/interpreter.patch
new file mode 100644
index 000000000000..f7e212d57111
--- /dev/null
+++ b/pkgs/by-name/pl/platformio-core/interpreter.patch
@@ -0,0 +1,22 @@
+diff --git a/platformio/proc.py b/platformio/proc.py
+index 707245a1..cae17a29 100644
+--- a/platformio/proc.py
++++ b/platformio/proc.py
+@@ -165,7 +165,7 @@ def is_container():
+ 
+ 
+ def get_pythonexe_path():
+-    return os.environ.get("PYTHONEXEPATH", os.path.normpath(sys.executable))
++    return "@interpreter@"
+ 
+ 
+ def copy_pythonpath_to_osenv():
+@@ -181,7 +181,7 @@ def copy_pythonpath_to_osenv():
+             )
+         if all(conditions):
+             _PYTHONPATH.append(p)
+-    os.environ["PYTHONPATH"] = os.pathsep.join(_PYTHONPATH)
++    os.environ["PYTHONPATH"] = os.pathsep.join(sys.path)
+ 
+ 
+ def where_is_program(program, envpath=None):
diff --git a/pkgs/by-name/pl/platformio-core/missing-udev-rules-nixos.patch b/pkgs/by-name/pl/platformio-core/missing-udev-rules-nixos.patch
new file mode 100644
index 000000000000..878470920577
--- /dev/null
+++ b/pkgs/by-name/pl/platformio-core/missing-udev-rules-nixos.patch
@@ -0,0 +1,12 @@
+diff --git a/platformio/exception.py b/platformio/exception.py
+index 80ffb496..ea064f97 100644
+--- a/platformio/exception.py
++++ b/platformio/exception.py
+@@ -49,6 +49,7 @@ class MissedUdevRules(InvalidUdevRules):
+     MESSAGE = (
+         "Warning! Please install `99-platformio-udev.rules`. \nMore details: "
+         "https://docs.platformio.org/en/latest/core/installation/udev-rules.html"
++        "On NixOS set `services.udev.packages = with pkgs; [ platformio-core.udev ];`."
+     )
+ 
+ 
diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
new file mode 100644
index 000000000000..f0afbb6b5642
--- /dev/null
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -0,0 +1,230 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+  installShellFiles,
+  git,
+  spdx-license-list-data,
+  replaceVars,
+  writableTmpDirAsHomeHook,
+  udevCheckHook,
+}:
+
+with python3Packages;
+buildPythonApplication rec {
+  pname = "platformio";
+  version = "6.1.18";
+  pyproject = true;
+
+  # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
+  src = fetchFromGitHub {
+    owner = "platformio";
+    repo = "platformio-core";
+    tag = "v${version}";
+    hash = "sha256-h9/xDWXCoGHQ9r2f/ZzAtwTAs4qzDrvVAQ2kuLS9Lk8=";
+  };
+
+  outputs = [
+    "out"
+    "udev"
+  ];
+
+  patches = [
+    (replaceVars ./interpreter.patch {
+      interpreter = (python3Packages.python.withPackages (_: dependencies)).interpreter;
+    })
+    (replaceVars ./use-local-spdx-license-list.patch {
+      spdx_license_list_data = spdx-license-list-data.json;
+    })
+    ./missing-udev-rules-nixos.patch
+    (fetchpatch {
+      # restore PYTHONPATH when calling scons
+      # https://github.com/platformio/platformio-core/commit/097de2be98af533578671baa903a3ae825d90b94
+      url = "https://github.com/platformio/platformio-core/commit/097de2be98af533578671baa903a3ae825d90b94.patch";
+      hash = "sha256-yq+/QHCkhAkFND11MbKFiiWT3oF1cHhgWj5JkYjwuY0=";
+      revert = true;
+    })
+    ./builder-prioritize-python-env-in-path.patch
+  ];
+
+  postPatch = ''
+    # Disable update checks at runtime
+    substituteInPlace platformio/maintenance.py --replace-fail '    check_platformio_upgrade()' ""
+
+    # Remove filterwarnings which fails on new deprecations in Python 3.12 for 3.14
+    rm tox.ini
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    udevCheckHook
+  ];
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = true;
+
+  dependencies = [
+    aiofiles
+    ajsonrpc
+    bottle
+    click
+    click-completion
+    colorama
+    esp-idf-size
+    git
+    intelhex
+    lockfile
+    marshmallow
+    pip
+    pyelftools
+    pyserial
+    pyyaml
+    requests
+    rich-click
+    semantic-version
+    setuptools
+    spdx-license-list-data.json
+    starlette
+    tabulate
+    uvicorn
+    wheel
+    wsproto
+    zeroconf
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    chardet
+  ];
+
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+  '';
+
+  nativeCheckInputs = [
+    jsondiff
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # Install udev rules into a separate output so all of platformio-core is not a dependency if
+  # you want to use the udev rules on NixOS but not install platformio in your system packages.
+  postInstall = ''
+    mkdir -p $udev/lib/udev/rules.d
+    cp platformio/assets/system/99-platformio-udev.rules $udev/lib/udev/rules.d/99-platformio-udev.rules
+
+    installShellCompletion --cmd platformio \
+      --bash <(_PLATFORMIO_COMPLETE=bash_source $out/bin/platformio) \
+      --zsh <(_PLATFORMIO_COMPLETE=zsh_source $out/bin/platformio) \
+      --fish <(_PLATFORMIO_COMPLETE=fish_source $out/bin/platformio)
+
+    installShellCompletion --cmd pio \
+      --bash <(_PIO_COMPLETE=bash_source $out/bin/pio) \
+      --zsh <(_PIO_COMPLETE=zsh_source $out/bin/pio) \
+      --fish <(_PIO_COMPLETE=fish_source $out/bin/pio)
+  '';
+
+  enabledTestPaths = [
+    "tests"
+  ];
+
+  disabledTestPaths = [
+    "tests/commands/pkg/test_install.py"
+    "tests/commands/pkg/test_list.py"
+    "tests/commands/pkg/test_outdated.py"
+    "tests/commands/pkg/test_search.py"
+    "tests/commands/pkg/test_show.py"
+    "tests/commands/pkg/test_uninstall.py"
+    "tests/commands/pkg/test_update.py"
+    "tests/commands/test_boards.py"
+    "tests/commands/test_check.py"
+    "tests/commands/test_platform.py"
+    "tests/commands/test_run.py"
+    "tests/commands/test_test.py"
+    "tests/misc/test_maintenance.py"
+
+    # requires internet connection
+    "tests/misc/ino2cpp/test_ino2cpp.py"
+
+    "tests/commands/pkg/test_exec.py::test_pkg_specified"
+    "tests/commands/pkg/test_exec.py::test_unrecognized_options"
+    "tests/commands/test_ci.py::test_ci_boards"
+    "tests/commands/test_ci.py::test_ci_build_dir"
+    "tests/commands/test_ci.py::test_ci_keep_build_dir"
+    "tests/commands/test_ci.py::test_ci_lib_and_board"
+    "tests/commands/test_ci.py::test_ci_project_conf"
+    "tests/commands/test_init.py::test_init_custom_framework"
+    "tests/commands/test_init.py::test_init_duplicated_boards"
+    "tests/commands/test_init.py::test_init_enable_auto_uploading"
+    "tests/commands/test_init.py::test_init_ide_atom"
+    "tests/commands/test_init.py::test_init_ide_clion"
+    "tests/commands/test_init.py::test_init_ide_eclipse"
+    "tests/commands/test_init.py::test_init_ide_vscode"
+    "tests/commands/test_init.py::test_init_incorrect_board"
+    "tests/commands/test_init.py::test_init_special_board"
+    "tests/commands/test_lib.py::test_global_install_archive"
+    "tests/commands/test_lib.py::test_global_install_registry"
+    "tests/commands/test_lib.py::test_global_install_repository"
+    "tests/commands/test_lib.py::test_global_lib_list"
+    "tests/commands/test_lib.py::test_global_lib_uninstall"
+    "tests/commands/test_lib.py::test_global_lib_update"
+    "tests/commands/test_lib.py::test_global_lib_update_check"
+    "tests/commands/test_lib.py::test_install_duplicates"
+    "tests/commands/test_lib.py::test_lib_show"
+    "tests/commands/test_lib.py::test_lib_stats"
+    "tests/commands/test_lib.py::test_saving_deps"
+    "tests/commands/test_lib.py::test_search"
+    "tests/commands/test_lib.py::test_update"
+    "tests/commands/test_lib_complex.py::test_global_install_archive"
+    "tests/commands/test_lib_complex.py::test_global_install_registry"
+    "tests/commands/test_lib_complex.py::test_global_install_repository"
+    "tests/commands/test_lib_complex.py::test_global_lib_list"
+    "tests/commands/test_lib_complex.py::test_global_lib_uninstall"
+    "tests/commands/test_lib_complex.py::test_global_lib_update"
+    "tests/commands/test_lib_complex.py::test_global_lib_update_check"
+    "tests/commands/test_lib_complex.py::test_install_duplicates"
+    "tests/commands/test_lib_complex.py::test_lib_show"
+    "tests/commands/test_lib_complex.py::test_lib_stats"
+    "tests/commands/test_lib_complex.py::test_search"
+    "tests/package/test_manager.py::test_download"
+    "tests/package/test_manager.py::test_install_force"
+    "tests/package/test_manager.py::test_install_from_registry"
+    "tests/package/test_manager.py::test_install_lib_depndencies"
+    "tests/package/test_manager.py::test_registry"
+    "tests/package/test_manager.py::test_uninstall"
+    "tests/package/test_manager.py::test_update_with_metadata"
+    "tests/package/test_manager.py::test_update_without_metadata"
+    "tests/test_builder.py::test_build_flags"
+    "tests/test_builder.py::test_build_unflags"
+    "tests/test_builder.py::test_debug_custom_build_flags"
+    "tests/test_builder.py::test_debug_default_build_flags"
+    "tests/test_misc.py::test_api_cache"
+    "tests/test_misc.py::test_ping_internet_ips"
+    "tests/test_misc.py::test_platformio_cli"
+    "tests/test_pkgmanifest.py::test_packages"
+  ];
+
+  disabledTests = [
+    # requires internet connection
+    "test_api_cache"
+    "test_ping_internet_ips"
+    "test_metadata_dump"
+  ];
+
+  passthru = {
+    python = python3Packages.python;
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/platformio/platformio-core/releases/tag/${src.tag}";
+    description = "Open source ecosystem for IoT development";
+    downloadPage = "https://github.com/platformio/platformio-core";
+    homepage = "https://platformio.org";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      mog
+      makefu
+    ];
+    mainProgram = "platformio";
+  };
+}
diff --git a/pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch b/pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch
new file mode 100644
index 000000000000..6496699a799c
--- /dev/null
+++ b/pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch
@@ -0,0 +1,17 @@
+diff --git a/platformio/package/manifest/schema.py b/platformio/package/manifest/schema.py
+index 47efae59..6c2cfaed 100644
+--- a/platformio/package/manifest/schema.py
++++ b/platformio/package/manifest/schema.py
+@@ -276,9 +276,6 @@ class ManifestSchema(BaseSchema):
+     @staticmethod
+     @memoized(expire="1h")
+     def load_spdx_licenses():
+-        version = "3.26.0"
+-        spdx_data_url = (
+-            "https://raw.githubusercontent.com/spdx/license-list-data/"
+-            f"v{version}/json/licenses.json"
+-        )
+-        return json.loads(fetch_remote_content(spdx_data_url))
++        with open("@spdx_license_list_data@/json/licenses.json") as fd:
++            spdx = json.load(fd)
++        return spdx
diff --git a/pkgs/development/embedded/platformio/builder-prioritize-python-env-in-path.patch b/pkgs/development/embedded/platformio/builder-prioritize-python-env-in-path.patch
deleted file mode 100644
index f9e60ce91a20..000000000000
--- a/pkgs/development/embedded/platformio/builder-prioritize-python-env-in-path.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/platformio/builder/main.py
-+++ b/platformio/builder/main.py
-@@ -46,6 +46,8 @@ clivars.AddVariables(
-     ("PROGRAM_ARGS",),
- )
- 
-+os.environ["PATH"] = os.pathsep.join([os.path.dirname(get_pythonexe_path()), os.environ.get("PATH")])
-+
- DEFAULT_ENV_OPTIONS = dict(
-     tools=[
-         "ar",
diff --git a/pkgs/development/embedded/platformio/chrootenv.nix b/pkgs/development/embedded/platformio/chrootenv.nix
deleted file mode 100644
index 870ce06d0ede..000000000000
--- a/pkgs/development/embedded/platformio/chrootenv.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildFHSEnv,
-  platformio-core,
-}:
-
-let
-  pio-pkgs =
-    pkgs:
-    let
-      inherit (platformio-core) python;
-    in
-    (with pkgs; [
-      platformio-core
-      zlib
-      git
-      xdg-user-dirs
-      ncurses
-      udev
-    ])
-    ++ (with python.pkgs; [
-      python
-      setuptools
-      pip
-      bottle
-    ]);
-
-in
-buildFHSEnv {
-  pname = "platformio";
-  inherit (platformio-core) version;
-
-  targetPkgs = pio-pkgs;
-  # disabled temporarily because fastdiff no longer support 32bit
-  # multiPkgs = pio-pkgs;
-
-  meta = with lib; {
-    description = "Open source ecosystem for IoT development";
-    homepage = "https://platformio.org";
-    maintainers = with maintainers; [ mog ];
-    license = licenses.asl20;
-    platforms = with platforms; linux;
-  };
-
-  extraInstallCommands = ''
-    ln -s $out/bin/platformio $out/bin/pio
-    ln -s ${platformio-core.udev}/lib $out/lib
-  '';
-
-  runScript = "platformio";
-}
diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
deleted file mode 100644
index f0afbb6b5642..000000000000
--- a/pkgs/development/embedded/platformio/core.nix
+++ /dev/null
@@ -1,230 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  fetchpatch,
-  installShellFiles,
-  git,
-  spdx-license-list-data,
-  replaceVars,
-  writableTmpDirAsHomeHook,
-  udevCheckHook,
-}:
-
-with python3Packages;
-buildPythonApplication rec {
-  pname = "platformio";
-  version = "6.1.18";
-  pyproject = true;
-
-  # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
-  src = fetchFromGitHub {
-    owner = "platformio";
-    repo = "platformio-core";
-    tag = "v${version}";
-    hash = "sha256-h9/xDWXCoGHQ9r2f/ZzAtwTAs4qzDrvVAQ2kuLS9Lk8=";
-  };
-
-  outputs = [
-    "out"
-    "udev"
-  ];
-
-  patches = [
-    (replaceVars ./interpreter.patch {
-      interpreter = (python3Packages.python.withPackages (_: dependencies)).interpreter;
-    })
-    (replaceVars ./use-local-spdx-license-list.patch {
-      spdx_license_list_data = spdx-license-list-data.json;
-    })
-    ./missing-udev-rules-nixos.patch
-    (fetchpatch {
-      # restore PYTHONPATH when calling scons
-      # https://github.com/platformio/platformio-core/commit/097de2be98af533578671baa903a3ae825d90b94
-      url = "https://github.com/platformio/platformio-core/commit/097de2be98af533578671baa903a3ae825d90b94.patch";
-      hash = "sha256-yq+/QHCkhAkFND11MbKFiiWT3oF1cHhgWj5JkYjwuY0=";
-      revert = true;
-    })
-    ./builder-prioritize-python-env-in-path.patch
-  ];
-
-  postPatch = ''
-    # Disable update checks at runtime
-    substituteInPlace platformio/maintenance.py --replace-fail '    check_platformio_upgrade()' ""
-
-    # Remove filterwarnings which fails on new deprecations in Python 3.12 for 3.14
-    rm tox.ini
-  '';
-
-  nativeBuildInputs = [
-    installShellFiles
-    udevCheckHook
-  ];
-
-  build-system = [ setuptools ];
-
-  pythonRelaxDeps = true;
-
-  dependencies = [
-    aiofiles
-    ajsonrpc
-    bottle
-    click
-    click-completion
-    colorama
-    esp-idf-size
-    git
-    intelhex
-    lockfile
-    marshmallow
-    pip
-    pyelftools
-    pyserial
-    pyyaml
-    requests
-    rich-click
-    semantic-version
-    setuptools
-    spdx-license-list-data.json
-    starlette
-    tabulate
-    uvicorn
-    wheel
-    wsproto
-    zeroconf
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    chardet
-  ];
-
-  preCheck = ''
-    export PATH=$PATH:$out/bin
-  '';
-
-  nativeCheckInputs = [
-    jsondiff
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  # Install udev rules into a separate output so all of platformio-core is not a dependency if
-  # you want to use the udev rules on NixOS but not install platformio in your system packages.
-  postInstall = ''
-    mkdir -p $udev/lib/udev/rules.d
-    cp platformio/assets/system/99-platformio-udev.rules $udev/lib/udev/rules.d/99-platformio-udev.rules
-
-    installShellCompletion --cmd platformio \
-      --bash <(_PLATFORMIO_COMPLETE=bash_source $out/bin/platformio) \
-      --zsh <(_PLATFORMIO_COMPLETE=zsh_source $out/bin/platformio) \
-      --fish <(_PLATFORMIO_COMPLETE=fish_source $out/bin/platformio)
-
-    installShellCompletion --cmd pio \
-      --bash <(_PIO_COMPLETE=bash_source $out/bin/pio) \
-      --zsh <(_PIO_COMPLETE=zsh_source $out/bin/pio) \
-      --fish <(_PIO_COMPLETE=fish_source $out/bin/pio)
-  '';
-
-  enabledTestPaths = [
-    "tests"
-  ];
-
-  disabledTestPaths = [
-    "tests/commands/pkg/test_install.py"
-    "tests/commands/pkg/test_list.py"
-    "tests/commands/pkg/test_outdated.py"
-    "tests/commands/pkg/test_search.py"
-    "tests/commands/pkg/test_show.py"
-    "tests/commands/pkg/test_uninstall.py"
-    "tests/commands/pkg/test_update.py"
-    "tests/commands/test_boards.py"
-    "tests/commands/test_check.py"
-    "tests/commands/test_platform.py"
-    "tests/commands/test_run.py"
-    "tests/commands/test_test.py"
-    "tests/misc/test_maintenance.py"
-
-    # requires internet connection
-    "tests/misc/ino2cpp/test_ino2cpp.py"
-
-    "tests/commands/pkg/test_exec.py::test_pkg_specified"
-    "tests/commands/pkg/test_exec.py::test_unrecognized_options"
-    "tests/commands/test_ci.py::test_ci_boards"
-    "tests/commands/test_ci.py::test_ci_build_dir"
-    "tests/commands/test_ci.py::test_ci_keep_build_dir"
-    "tests/commands/test_ci.py::test_ci_lib_and_board"
-    "tests/commands/test_ci.py::test_ci_project_conf"
-    "tests/commands/test_init.py::test_init_custom_framework"
-    "tests/commands/test_init.py::test_init_duplicated_boards"
-    "tests/commands/test_init.py::test_init_enable_auto_uploading"
-    "tests/commands/test_init.py::test_init_ide_atom"
-    "tests/commands/test_init.py::test_init_ide_clion"
-    "tests/commands/test_init.py::test_init_ide_eclipse"
-    "tests/commands/test_init.py::test_init_ide_vscode"
-    "tests/commands/test_init.py::test_init_incorrect_board"
-    "tests/commands/test_init.py::test_init_special_board"
-    "tests/commands/test_lib.py::test_global_install_archive"
-    "tests/commands/test_lib.py::test_global_install_registry"
-    "tests/commands/test_lib.py::test_global_install_repository"
-    "tests/commands/test_lib.py::test_global_lib_list"
-    "tests/commands/test_lib.py::test_global_lib_uninstall"
-    "tests/commands/test_lib.py::test_global_lib_update"
-    "tests/commands/test_lib.py::test_global_lib_update_check"
-    "tests/commands/test_lib.py::test_install_duplicates"
-    "tests/commands/test_lib.py::test_lib_show"
-    "tests/commands/test_lib.py::test_lib_stats"
-    "tests/commands/test_lib.py::test_saving_deps"
-    "tests/commands/test_lib.py::test_search"
-    "tests/commands/test_lib.py::test_update"
-    "tests/commands/test_lib_complex.py::test_global_install_archive"
-    "tests/commands/test_lib_complex.py::test_global_install_registry"
-    "tests/commands/test_lib_complex.py::test_global_install_repository"
-    "tests/commands/test_lib_complex.py::test_global_lib_list"
-    "tests/commands/test_lib_complex.py::test_global_lib_uninstall"
-    "tests/commands/test_lib_complex.py::test_global_lib_update"
-    "tests/commands/test_lib_complex.py::test_global_lib_update_check"
-    "tests/commands/test_lib_complex.py::test_install_duplicates"
-    "tests/commands/test_lib_complex.py::test_lib_show"
-    "tests/commands/test_lib_complex.py::test_lib_stats"
-    "tests/commands/test_lib_complex.py::test_search"
-    "tests/package/test_manager.py::test_download"
-    "tests/package/test_manager.py::test_install_force"
-    "tests/package/test_manager.py::test_install_from_registry"
-    "tests/package/test_manager.py::test_install_lib_depndencies"
-    "tests/package/test_manager.py::test_registry"
-    "tests/package/test_manager.py::test_uninstall"
-    "tests/package/test_manager.py::test_update_with_metadata"
-    "tests/package/test_manager.py::test_update_without_metadata"
-    "tests/test_builder.py::test_build_flags"
-    "tests/test_builder.py::test_build_unflags"
-    "tests/test_builder.py::test_debug_custom_build_flags"
-    "tests/test_builder.py::test_debug_default_build_flags"
-    "tests/test_misc.py::test_api_cache"
-    "tests/test_misc.py::test_ping_internet_ips"
-    "tests/test_misc.py::test_platformio_cli"
-    "tests/test_pkgmanifest.py::test_packages"
-  ];
-
-  disabledTests = [
-    # requires internet connection
-    "test_api_cache"
-    "test_ping_internet_ips"
-    "test_metadata_dump"
-  ];
-
-  passthru = {
-    python = python3Packages.python;
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/platformio/platformio-core/releases/tag/${src.tag}";
-    description = "Open source ecosystem for IoT development";
-    downloadPage = "https://github.com/platformio/platformio-core";
-    homepage = "https://platformio.org";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      mog
-      makefu
-    ];
-    mainProgram = "platformio";
-  };
-}
diff --git a/pkgs/development/embedded/platformio/default.nix b/pkgs/development/embedded/platformio/default.nix
deleted file mode 100644
index 53eb74caaf79..000000000000
--- a/pkgs/development/embedded/platformio/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ newScope }:
-
-let
-  callPackage = newScope self;
-
-  self = {
-    platformio-core = callPackage ./core.nix { };
-
-    platformio-chrootenv = callPackage ./chrootenv.nix { };
-  };
-
-in
-self
diff --git a/pkgs/development/embedded/platformio/interpreter.patch b/pkgs/development/embedded/platformio/interpreter.patch
deleted file mode 100644
index f7e212d57111..000000000000
--- a/pkgs/development/embedded/platformio/interpreter.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/platformio/proc.py b/platformio/proc.py
-index 707245a1..cae17a29 100644
---- a/platformio/proc.py
-+++ b/platformio/proc.py
-@@ -165,7 +165,7 @@ def is_container():
- 
- 
- def get_pythonexe_path():
--    return os.environ.get("PYTHONEXEPATH", os.path.normpath(sys.executable))
-+    return "@interpreter@"
- 
- 
- def copy_pythonpath_to_osenv():
-@@ -181,7 +181,7 @@ def copy_pythonpath_to_osenv():
-             )
-         if all(conditions):
-             _PYTHONPATH.append(p)
--    os.environ["PYTHONPATH"] = os.pathsep.join(_PYTHONPATH)
-+    os.environ["PYTHONPATH"] = os.pathsep.join(sys.path)
- 
- 
- def where_is_program(program, envpath=None):
diff --git a/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch b/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
deleted file mode 100644
index 878470920577..000000000000
--- a/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/platformio/exception.py b/platformio/exception.py
-index 80ffb496..ea064f97 100644
---- a/platformio/exception.py
-+++ b/platformio/exception.py
-@@ -49,6 +49,7 @@ class MissedUdevRules(InvalidUdevRules):
-     MESSAGE = (
-         "Warning! Please install `99-platformio-udev.rules`. \nMore details: "
-         "https://docs.platformio.org/en/latest/core/installation/udev-rules.html"
-+        "On NixOS set `services.udev.packages = with pkgs; [ platformio-core.udev ];`."
-     )
- 
- 
diff --git a/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch b/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch
deleted file mode 100644
index 6496699a799c..000000000000
--- a/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/platformio/package/manifest/schema.py b/platformio/package/manifest/schema.py
-index 47efae59..6c2cfaed 100644
---- a/platformio/package/manifest/schema.py
-+++ b/platformio/package/manifest/schema.py
-@@ -276,9 +276,6 @@ class ManifestSchema(BaseSchema):
-     @staticmethod
-     @memoized(expire="1h")
-     def load_spdx_licenses():
--        version = "3.26.0"
--        spdx_data_url = (
--            "https://raw.githubusercontent.com/spdx/license-list-data/"
--            f"v{version}/json/licenses.json"
--        )
--        return json.loads(fetch_remote_content(spdx_data_url))
-+        with open("@spdx_license_list_data@/json/licenses.json") as fd:
-+            spdx = json.load(fd)
-+        return spdx
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2ce5c92790a8..e8fb4a9b402f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1900,6 +1900,12 @@ mapAliases {
   pio = throw "pio has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   pipewire_0_2 = throw "pipewire_0_2 has been removed as it is outdated and no longer used"; # Added 2024-07-28
   pipewire-media-session = throw "pipewire-media-session is no longer maintained and has been removed. Please use Wireplumber instead.";
+  platformioPackages = {
+    inherit
+      platformio-core
+      platformio-chrootenv
+      ;
+  }; # Added 2025-09-04
   platypus = throw "platypus is unmaintained and has not merged Python3 support"; # Added 2025-03-20
   pleroma-otp = throw "'pleroma-otp' has been renamed to/replaced by 'pleroma'"; # Converted to throw 2024-10-17
   plex-media-player = throw "'plex-media-player' has been discontinued, the new official client is available as 'plex-desktop'"; # Added 2025-05-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb1dcee87fe4..7e9654acd749 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3958,13 +3958,7 @@ with pkgs;
     inherit (darwin) DarwinTools;
   };
 
-  platformioPackages = dontRecurseIntoAttrs (callPackage ../development/embedded/platformio { });
-  platformio =
-    if stdenv.hostPlatform.isLinux then
-      platformioPackages.platformio-chrootenv
-    else
-      platformioPackages.platformio-core;
-  platformio-core = platformioPackages.platformio-core;
+  platformio = if stdenv.hostPlatform.isLinux then platformio-chrootenv else platformio-core;
 
   playbar2 = libsForQt5.callPackage ../applications/audio/playbar2 { };
 
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 386a91305deb..ccff7dba3fd0 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -11,7 +11,6 @@
     with super;
     lib.mapAttrs (_: set: recurseIntoAttrs set) {
       inherit (super)
-        platformioPackages
         rPackages
         sourceHanPackages
         ;
