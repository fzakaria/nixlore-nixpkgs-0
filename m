From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformioPackages: move packages inside to top-level
Date: Thu, 04 Sep 2025 13:51:07 +0000
Message-ID: <440173.patch.a3d26832c739@nixpkgs.nixlore.dev>
In-Reply-To: <440173@nixpkgs.nixlore.dev>
References: <440173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440173/commits/a3d26832c73919870267bc8e04d9c75cb28b8ea9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e074e65372aa6dce545e62354142a9165fb5801)
---
 .../pl/platformio-chrootenv/package.nix       |  51 ++++
 .../pl/platformio-core/interpreter.patch      |  22 ++
 .../missing-udev-rules-nixos.patch            |  12 +
 pkgs/by-name/pl/platformio-core/package.nix   | 220 ++++++++++++++++++
 .../use-local-spdx-license-list.patch         |  17 ++
 .../embedded/platformio/chrootenv.nix         |  51 ----
 pkgs/development/embedded/platformio/core.nix | 220 ------------------
 .../embedded/platformio/default.nix           |  13 --
 .../embedded/platformio/interpreter.patch     |  22 --
 .../platformio/missing-udev-rules-nixos.patch |  12 -
 .../use-local-spdx-license-list.patch         |  17 --
 pkgs/top-level/aliases.nix                    |   6 +
 pkgs/top-level/all-packages.nix               |   8 +-
 pkgs/top-level/packages-config.nix            |   1 -
 14 files changed, 329 insertions(+), 343 deletions(-)
 create mode 100644 pkgs/by-name/pl/platformio-chrootenv/package.nix
 create mode 100644 pkgs/by-name/pl/platformio-core/interpreter.patch
 create mode 100644 pkgs/by-name/pl/platformio-core/missing-udev-rules-nixos.patch
 create mode 100644 pkgs/by-name/pl/platformio-core/package.nix
 create mode 100644 pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch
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
index 000000000000..04d824325262
--- /dev/null
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -0,0 +1,220 @@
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
+      interpreter = (python3Packages.python.withPackages (_: propagatedBuildInputs)).interpreter;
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
+    setuptools
+  ];
+
+  pythonRelaxDeps = true;
+
+  propagatedBuildInputs = [
+    aiofiles
+    ajsonrpc
+    bottle
+    click
+    click-completion
+    colorama
+    git
+    lockfile
+    marshmallow
+    pyelftools
+    pyserial
+    requests
+    semantic-version
+    setuptools
+    spdx-license-list-data.json
+    starlette
+    tabulate
+    uvicorn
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
+    # requires internet connection
+    "tests/misc/ino2cpp/test_ino2cpp.py"
+  ];
+
+  disabledTests = [
+    # requires internet connection
+    "test_api_cache"
+    "test_ping_internet_ips"
+    "test_metadata_dump"
+  ];
+
+  pytestFlagsArray = [
+    "tests"
+  ]
+  ++ (map (e: "--deselect tests/${e}") [
+    "commands/pkg/test_exec.py::test_pkg_specified"
+    "commands/pkg/test_exec.py::test_unrecognized_options"
+    "commands/test_ci.py::test_ci_boards"
+    "commands/test_ci.py::test_ci_build_dir"
+    "commands/test_ci.py::test_ci_keep_build_dir"
+    "commands/test_ci.py::test_ci_lib_and_board"
+    "commands/test_ci.py::test_ci_project_conf"
+    "commands/test_init.py::test_init_custom_framework"
+    "commands/test_init.py::test_init_duplicated_boards"
+    "commands/test_init.py::test_init_enable_auto_uploading"
+    "commands/test_init.py::test_init_ide_atom"
+    "commands/test_init.py::test_init_ide_clion"
+    "commands/test_init.py::test_init_ide_eclipse"
+    "commands/test_init.py::test_init_ide_vscode"
+    "commands/test_init.py::test_init_incorrect_board"
+    "commands/test_init.py::test_init_special_board"
+    "commands/test_lib.py::test_global_install_archive"
+    "commands/test_lib.py::test_global_install_registry"
+    "commands/test_lib.py::test_global_install_repository"
+    "commands/test_lib.py::test_global_lib_list"
+    "commands/test_lib.py::test_global_lib_uninstall"
+    "commands/test_lib.py::test_global_lib_update"
+    "commands/test_lib.py::test_global_lib_update_check"
+    "commands/test_lib.py::test_install_duplicates"
+    "commands/test_lib.py::test_lib_show"
+    "commands/test_lib.py::test_lib_stats"
+    "commands/test_lib.py::test_saving_deps"
+    "commands/test_lib.py::test_search"
+    "commands/test_lib.py::test_update"
+    "commands/test_lib_complex.py::test_global_install_archive"
+    "commands/test_lib_complex.py::test_global_install_registry"
+    "commands/test_lib_complex.py::test_global_install_repository"
+    "commands/test_lib_complex.py::test_global_lib_list"
+    "commands/test_lib_complex.py::test_global_lib_uninstall"
+    "commands/test_lib_complex.py::test_global_lib_update"
+    "commands/test_lib_complex.py::test_global_lib_update_check"
+    "commands/test_lib_complex.py::test_install_duplicates"
+    "commands/test_lib_complex.py::test_lib_show"
+    "commands/test_lib_complex.py::test_lib_stats"
+    "commands/test_lib_complex.py::test_search"
+    "package/test_manager.py::test_download"
+    "package/test_manager.py::test_install_force"
+    "package/test_manager.py::test_install_from_registry"
+    "package/test_manager.py::test_install_lib_depndencies"
+    "package/test_manager.py::test_registry"
+    "package/test_manager.py::test_uninstall"
+    "package/test_manager.py::test_update_with_metadata"
+    "package/test_manager.py::test_update_without_metadata"
+    "test_builder.py::test_build_flags"
+    "test_builder.py::test_build_unflags"
+    "test_builder.py::test_debug_custom_build_flags"
+    "test_builder.py::test_debug_default_build_flags"
+    "test_misc.py::test_api_cache"
+    "test_misc.py::test_ping_internet_ips"
+    "test_misc.py::test_platformio_cli"
+    "test_pkgmanifest.py::test_packages"
+  ]);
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
index 04d824325262..000000000000
--- a/pkgs/development/embedded/platformio/core.nix
+++ /dev/null
@@ -1,220 +0,0 @@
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
-      interpreter = (python3Packages.python.withPackages (_: propagatedBuildInputs)).interpreter;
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
-    setuptools
-  ];
-
-  pythonRelaxDeps = true;
-
-  propagatedBuildInputs = [
-    aiofiles
-    ajsonrpc
-    bottle
-    click
-    click-completion
-    colorama
-    git
-    lockfile
-    marshmallow
-    pyelftools
-    pyserial
-    requests
-    semantic-version
-    setuptools
-    spdx-license-list-data.json
-    starlette
-    tabulate
-    uvicorn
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
-    # requires internet connection
-    "tests/misc/ino2cpp/test_ino2cpp.py"
-  ];
-
-  disabledTests = [
-    # requires internet connection
-    "test_api_cache"
-    "test_ping_internet_ips"
-    "test_metadata_dump"
-  ];
-
-  pytestFlagsArray = [
-    "tests"
-  ]
-  ++ (map (e: "--deselect tests/${e}") [
-    "commands/pkg/test_exec.py::test_pkg_specified"
-    "commands/pkg/test_exec.py::test_unrecognized_options"
-    "commands/test_ci.py::test_ci_boards"
-    "commands/test_ci.py::test_ci_build_dir"
-    "commands/test_ci.py::test_ci_keep_build_dir"
-    "commands/test_ci.py::test_ci_lib_and_board"
-    "commands/test_ci.py::test_ci_project_conf"
-    "commands/test_init.py::test_init_custom_framework"
-    "commands/test_init.py::test_init_duplicated_boards"
-    "commands/test_init.py::test_init_enable_auto_uploading"
-    "commands/test_init.py::test_init_ide_atom"
-    "commands/test_init.py::test_init_ide_clion"
-    "commands/test_init.py::test_init_ide_eclipse"
-    "commands/test_init.py::test_init_ide_vscode"
-    "commands/test_init.py::test_init_incorrect_board"
-    "commands/test_init.py::test_init_special_board"
-    "commands/test_lib.py::test_global_install_archive"
-    "commands/test_lib.py::test_global_install_registry"
-    "commands/test_lib.py::test_global_install_repository"
-    "commands/test_lib.py::test_global_lib_list"
-    "commands/test_lib.py::test_global_lib_uninstall"
-    "commands/test_lib.py::test_global_lib_update"
-    "commands/test_lib.py::test_global_lib_update_check"
-    "commands/test_lib.py::test_install_duplicates"
-    "commands/test_lib.py::test_lib_show"
-    "commands/test_lib.py::test_lib_stats"
-    "commands/test_lib.py::test_saving_deps"
-    "commands/test_lib.py::test_search"
-    "commands/test_lib.py::test_update"
-    "commands/test_lib_complex.py::test_global_install_archive"
-    "commands/test_lib_complex.py::test_global_install_registry"
-    "commands/test_lib_complex.py::test_global_install_repository"
-    "commands/test_lib_complex.py::test_global_lib_list"
-    "commands/test_lib_complex.py::test_global_lib_uninstall"
-    "commands/test_lib_complex.py::test_global_lib_update"
-    "commands/test_lib_complex.py::test_global_lib_update_check"
-    "commands/test_lib_complex.py::test_install_duplicates"
-    "commands/test_lib_complex.py::test_lib_show"
-    "commands/test_lib_complex.py::test_lib_stats"
-    "commands/test_lib_complex.py::test_search"
-    "package/test_manager.py::test_download"
-    "package/test_manager.py::test_install_force"
-    "package/test_manager.py::test_install_from_registry"
-    "package/test_manager.py::test_install_lib_depndencies"
-    "package/test_manager.py::test_registry"
-    "package/test_manager.py::test_uninstall"
-    "package/test_manager.py::test_update_with_metadata"
-    "package/test_manager.py::test_update_without_metadata"
-    "test_builder.py::test_build_flags"
-    "test_builder.py::test_build_unflags"
-    "test_builder.py::test_debug_custom_build_flags"
-    "test_builder.py::test_debug_default_build_flags"
-    "test_misc.py::test_api_cache"
-    "test_misc.py::test_ping_internet_ips"
-    "test_misc.py::test_platformio_cli"
-    "test_pkgmanifest.py::test_packages"
-  ]);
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
index 1c6ab00a9a11..56e9e552d870 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1507,6 +1507,12 @@ mapAliases {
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
   plots = throw "'plots' has been replaced by 'gnome-graphs'"; # Added 2025-02-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc18f7f276c7..797063ca2d04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4178,13 +4178,7 @@ with pkgs;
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
