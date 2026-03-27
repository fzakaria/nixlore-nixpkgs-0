From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.hatch: init at 1.16.2
Date: Fri, 27 Mar 2026 23:09:36 +0000
Message-ID: <504244.patch.75f8c1fc1dd8@nixpkgs.nixlore.dev>
In-Reply-To: <504244@nixpkgs.nixlore.dev>
References: <504244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504244/commits/75f8c1fc1dd8a8dfcc5dfcff0399772aed3952ed
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hatch/package.nix             | 212 +--------------
 pkgs/by-name/ha/hatch/paths.patch             |  58 -----
 .../python-modules/hatch/default.nix          | 242 ++++++++++++++++++
 .../python-modules/hatch/paths.patch          |  58 +++++
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 303 insertions(+), 269 deletions(-)
 delete mode 100644 pkgs/by-name/ha/hatch/paths.patch
 create mode 100644 pkgs/development/python-modules/hatch/default.nix
 create mode 100644 pkgs/development/python-modules/hatch/paths.patch

diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index 02e045bf6beb..9edc4e4b0c82 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -1,211 +1 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchFromGitHub,
-  replaceVars,
-  git,
-  cargo,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-  darwin,
-  nix-update-script,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "hatch";
-  version = "1.16.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pypa";
-    repo = "hatch";
-    tag = "hatch-v${finalAttrs.version}";
-    hash = "sha256-A91tpoNBTerB2e09dmvgwealId8mnjxcyiVyCkMxQlY=";
-  };
-
-  patches = [ (replaceVars ./paths.patch { uv = lib.getExe python3Packages.uv; }) ];
-
-  build-system = with python3Packages; [
-    hatchling
-    hatch-vcs
-  ];
-
-  pythonRemoveDeps = [ "uv" ];
-
-  dependencies =
-    with python3Packages;
-    [
-      click
-      hatchling
-      httpx
-      hyperlink
-      keyring
-      packaging
-      pexpect
-      platformdirs
-      pyproject-hooks
-      rich
-      shellingham
-      tomli-w
-      tomlkit
-      userpath
-      virtualenv
-    ]
-    ++ lib.optionals (pythonOlder "3.14") [
-      backports-zstd
-    ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      binary
-      flit-core
-      git
-      pytestCheckHook
-      pytest-mock
-      pytest-xdist
-      setuptools
-    ]
-    ++ [
-      cargo
-      versionCheckHook
-      writableTmpDirAsHomeHook
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.ps
-    ];
-
-  disabledTests = [
-    # AssertionError: assert (1980, 1, 2, 0, 0, 0) == (2020, 2, 2, 0, 0, 0)
-    "test_default"
-    "test_editable_default"
-    "test_editable_default_extra_dependencies"
-    "test_editable_default_force_include"
-    "test_editable_default_force_include_option"
-    "test_editable_default_symlink"
-    "test_editable_exact"
-    "test_editable_exact_extra_dependencies"
-    "test_editable_exact_force_include"
-    "test_editable_exact_force_include_build_data_precedence"
-    "test_editable_exact_force_include_option"
-    "test_editable_pth"
-    "test_explicit_path"
-
-    # Loosen hatchling runtime version dependency
-    "test_core"
-    # New failing
-    "test_guess_variant"
-    "test_open"
-    "test_no_open"
-    "test_uv_env"
-    "test_pyenv"
-    "test_pypirc"
-    # Relies on FHS
-    # Could not read ELF interpreter from any of the following paths: /bin/sh, /usr/bin/env, /bin/dash, /bin/ls
-    "test_new_selected_python"
-
-    # https://github.com/pypa/hatch/issues/2006
-    "test_project_location_basic_set_first_project"
-    "test_project_location_complex_set_first_project"
-
-    # TypeError: 'int' object is not subscriptable with newer packaging
-    "test_begin"
-    "test_continue"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # This test assumes it is running on macOS with a system shell on the PATH.
-    # It is not possible to run it in a nix build using a /nix/store shell.
-    # See https://github.com/pypa/hatch/pull/709 for the relevant code.
-    "test_populate_default_popen_kwargs_executable"
-
-    # Those tests fail because the final wheel is named '...2-macosx_11_0_arm64.whl' instead of
-    # '...2-macosx_14_0_arm64.whl'
-    "test_macos_archflags"
-    "test_macos_max_compat"
-
-    # https://github.com/pypa/hatch/issues/1942
-    "test_features"
-    "test_sync_dynamic_dependencies"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "test_resolve" ];
-
-  disabledTestPaths = [
-    # httpx.ConnectError: [Errno -3] Temporary failure in name resolution
-    "tests/workspaces/test_config.py"
-
-    # additional comment `-*- coding: utf-8 -*-` in output
-    "tests/backend/builders/test_sdist.py"
-
-    # missing output `Syncing dependencies`
-    "tests/cli/build/test_build.py"
-    "tests/cli/project/test_metadata.py"
-    "tests/cli/version/test_version.py"
-
-    # AttributeError: 'WheelBuilderConfig' object has no attribute 'sbom_files'
-    "tests/backend/builders/test_wheel.py::TestSBOMFiles"
-
-    # some issue with the version of `binary`
-    "tests/dep/test_sync.py::test_dependency_not_found"
-    "tests/dep/test_sync.py::test_marker_unmet"
-
-    # AssertionError on the version metadata
-    # https://github.com/pypa/hatch/issues/1877
-    "tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_all"
-    "tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
-    "tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
-    "tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
-    "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
-    "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
-    "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
-    "tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
-
-    # Table title centering changed in newer Rich
-    "tests/cli/dep/show/test_table.py"
-    "tests/cli/env/test_show.py"
-    "tests/cli/python/test_show.py"
-
-    # Version scheme failures with newer packaging
-    "tests/backend/version/scheme/test_standard.py::TestWithEpoch::test_correct[minor,dev-1!0.1.0.dev0]"
-    "tests/backend/version/scheme/test_standard.py::TestMultiple::test_correct[minor,dev-0.1.0.dev0]"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # AssertionError: assert [call('test h...2p32/bin/sh')] == [call('test h..., shell=True)]
-    # At index 0 diff:
-    #    call('test hatch-test.py3.10', shell=True, executable='/nix/store/b34ianga4diikh0kymkpqwmvba0mmzf7-bash-5.2p32/bin/sh')
-    # != call('test hatch-test.py3.10', shell=True)
-    "tests/cli/fmt/test_fmt.py"
-    "tests/cli/test/test_test.py"
-
-    # Dependency/versioning errors in the CLI tests, only seem to show up on Darwin
-    # https://github.com/pypa/hatch/issues/1893
-    "tests/cli/env/test_create.py::test_sync_dependencies_pip"
-    "tests/cli/env/test_create.py::test_sync_dependencies_uv"
-    "tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists"
-    "tests/cli/run/test_run.py::TestScriptRunner::test_dependencies"
-    "tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config"
-    "tests/cli/run/test_run.py::test_dependency_hash_checking"
-    "tests/cli/run/test_run.py::test_sync_dependencies"
-    "tests/cli/run/test_run.py::test_sync_project_dependencies"
-    "tests/cli/run/test_run.py::test_sync_project_features"
-    "tests/cli/version/test_version.py::test_no_compatibility_check_if_exists"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "hatch-v([0-9.]+)"
-      ];
-    };
-  };
-
-  meta = {
-    description = "Modern, extensible Python project manager";
-    homepage = "https://hatch.pypa.io/latest/";
-    changelog = "https://github.com/pypa/hatch/blob/hatch-v${finalAttrs.version}/docs/history/hatch.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ onny ];
-    mainProgram = "hatch";
-  };
-})
+{ python3Packages }: with python3Packages; toPythonApplication hatch
diff --git a/pkgs/by-name/ha/hatch/paths.patch b/pkgs/by-name/ha/hatch/paths.patch
deleted file mode 100644
index 51845d3406cb..000000000000
--- a/pkgs/by-name/ha/hatch/paths.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-diff --git a/src/hatch/env/virtual.py b/src/hatch/env/virtual.py
-index 72605e58..546b6ad1 100644
---- a/src/hatch/env/virtual.py
-+++ b/src/hatch/env/virtual.py
-@@ -108,26 +108,7 @@ class VirtualEnvironment(EnvironmentInterface):
-         if self.explicit_uv_path:
-             return self.explicit_uv_path
- 
--        from hatch.env.internal import is_default_environment
--
--        env_name = "hatch-uv"
--        if not (
--            # Prevent recursive loop
--            self.name == env_name
--            # Only if dependencies have been set by the user
--            or is_default_environment(env_name, self.app.project.config.internal_envs[env_name])
--        ):
--            uv_env = self.app.project.get_environment(env_name)
--            self.app.project.prepare_environment(uv_env)
--            with uv_env:
--                return self.platform.modules.shutil.which("uv")
--
--        import sysconfig
--
--        scripts_dir = sysconfig.get_path("scripts")
--        old_path = os.environ.get("PATH", os.defpath)
--        new_path = f"{scripts_dir}{os.pathsep}{old_path}"
--        return self.platform.modules.shutil.which("uv", path=new_path)
-+        return "@uv@"
- 
-     @cached_property
-     def distributions(self) -> InstalledDistributions:
-diff --git a/src/hatch/venv/core.py b/src/hatch/venv/core.py
-index d8c6379e..874f8936 100644
---- a/src/hatch/venv/core.py
-+++ b/src/hatch/venv/core.py
-@@ -131,7 +131,7 @@ class TempVirtualEnv(VirtualEnv):
- 
- class UVVirtualEnv(VirtualEnv):
-     def create(self, python, *, allow_system_packages=False):
--        command = [os.environ.get("HATCH_UV", "uv"), "venv", str(self.directory), "--python", python]
-+        command = [os.environ.get("HATCH_UV", "@uv@"), "venv", str(self.directory), "--python", python]
-         if allow_system_packages:
-             command.append("--system-site-packages")
- 
-diff --git a/tests/conftest.py b/tests/conftest.py
-index 44681a10..d7e91d36 100644
---- a/tests/conftest.py
-+++ b/tests/conftest.py
-@@ -205,7 +205,7 @@ def python_on_path():
- 
- @pytest.fixture(scope="session", autouse=True)
- def uv_on_path():
--    return shutil.which("uv")
-+    return "@uv@"
- 
- 
- @pytest.fixture(scope="session")
diff --git a/pkgs/development/python-modules/hatch/default.nix b/pkgs/development/python-modules/hatch/default.nix
new file mode 100644
index 000000000000..21c71e08c5f8
--- /dev/null
+++ b/pkgs/development/python-modules/hatch/default.nix
@@ -0,0 +1,242 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  replaceVars,
+  uv,
+
+  # build-system,
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  click,
+  httpx,
+  hyperlink,
+  keyring,
+  packaging,
+  pexpect,
+  platformdirs,
+  pyproject-hooks,
+  rich,
+  shellingham,
+  tomli-w,
+  tomlkit,
+  userpath,
+  virtualenv,
+  # python<3.14 only
+  pythonOlder,
+  backports-zstd,
+
+  # tests
+  binary,
+  cargo,
+  flit-core,
+  gitMinimal,
+  pytest-mock,
+  pytest-xdist,
+  pytestCheckHook,
+  setuptools,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+
+  darwin,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hatch";
+  version = "1.16.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pypa";
+    repo = "hatch";
+    tag = "hatch-v${finalAttrs.version}";
+    hash = "sha256-A91tpoNBTerB2e09dmvgwealId8mnjxcyiVyCkMxQlY=";
+  };
+
+  patches = [
+    (replaceVars ./paths.patch {
+      uv = lib.getExe uv;
+    })
+  ];
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  pythonRemoveDeps = [ "uv" ];
+
+  dependencies = [
+    click
+    hatchling
+    httpx
+    hyperlink
+    keyring
+    packaging
+    pexpect
+    platformdirs
+    pyproject-hooks
+    rich
+    shellingham
+    tomli-w
+    tomlkit
+    userpath
+    virtualenv
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [
+    backports-zstd
+  ];
+
+  nativeCheckInputs = [
+    binary
+    flit-core
+    pytest-mock
+    pytest-xdist
+    pytestCheckHook
+    setuptools
+    cargo
+    gitMinimal
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.ps
+  ];
+
+  disabledTests = [
+    # AssertionError: assert (1980, 1, 2, 0, 0, 0) == (2020, 2, 2, 0, 0, 0)
+    "test_default"
+    "test_editable_default"
+    "test_editable_default_extra_dependencies"
+    "test_editable_default_force_include"
+    "test_editable_default_force_include_option"
+    "test_editable_default_symlink"
+    "test_editable_exact"
+    "test_editable_exact_extra_dependencies"
+    "test_editable_exact_force_include"
+    "test_editable_exact_force_include_build_data_precedence"
+    "test_editable_exact_force_include_option"
+    "test_editable_pth"
+    "test_explicit_path"
+
+    # Loosen hatchling runtime version dependency
+    "test_core"
+    # New failing
+    "test_guess_variant"
+    "test_open"
+    "test_no_open"
+    "test_uv_env"
+    "test_pyenv"
+    "test_pypirc"
+    # Relies on FHS
+    # Could not read ELF interpreter from any of the following paths: /bin/sh, /usr/bin/env, /bin/dash, /bin/ls
+    "test_new_selected_python"
+
+    # https://github.com/pypa/hatch/issues/2006
+    "test_project_location_basic_set_first_project"
+    "test_project_location_complex_set_first_project"
+
+    # TypeError: 'int' object is not subscriptable with newer packaging
+    "test_begin"
+    "test_continue"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # This test assumes it is running on macOS with a system shell on the PATH.
+    # It is not possible to run it in a nix build using a /nix/store shell.
+    # See https://github.com/pypa/hatch/pull/709 for the relevant code.
+    "test_populate_default_popen_kwargs_executable"
+
+    # Those tests fail because the final wheel is named '...2-macosx_11_0_arm64.whl' instead of
+    # '...2-macosx_14_0_arm64.whl'
+    "test_macos_archflags"
+    "test_macos_max_compat"
+
+    # https://github.com/pypa/hatch/issues/1942
+    "test_features"
+    "test_sync_dynamic_dependencies"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "test_resolve" ];
+
+  disabledTestPaths = [
+    # httpx.ConnectError: [Errno -3] Temporary failure in name resolution
+    "tests/workspaces/test_config.py"
+
+    # additional comment `-*- coding: utf-8 -*-` in output
+    "tests/backend/builders/test_sdist.py"
+
+    # missing output `Syncing dependencies`
+    "tests/cli/build/test_build.py"
+    "tests/cli/project/test_metadata.py"
+    "tests/cli/version/test_version.py"
+
+    # AttributeError: 'WheelBuilderConfig' object has no attribute 'sbom_files'
+    "tests/backend/builders/test_wheel.py::TestSBOMFiles"
+
+    # some issue with the version of `binary`
+    "tests/dep/test_sync.py::test_dependency_not_found"
+    "tests/dep/test_sync.py::test_marker_unmet"
+
+    # AssertionError on the version metadata
+    # https://github.com/pypa/hatch/issues/1877
+    "tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_all"
+    "tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
+    "tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
+    "tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
+    "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
+    "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
+    "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
+    "tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
+
+    # Table title centering changed in newer Rich
+    "tests/cli/dep/show/test_table.py"
+    "tests/cli/env/test_show.py"
+    "tests/cli/python/test_show.py"
+
+    # Version scheme failures with newer packaging
+    "tests/backend/version/scheme/test_standard.py::TestWithEpoch::test_correct[minor,dev-1!0.1.0.dev0]"
+    "tests/backend/version/scheme/test_standard.py::TestMultiple::test_correct[minor,dev-0.1.0.dev0]"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: assert [call('test h...2p32/bin/sh')] == [call('test h..., shell=True)]
+    # At index 0 diff:
+    #    call('test hatch-test.py3.10', shell=True, executable='/nix/store/b34ianga4diikh0kymkpqwmvba0mmzf7-bash-5.2p32/bin/sh')
+    # != call('test hatch-test.py3.10', shell=True)
+    "tests/cli/fmt/test_fmt.py"
+    "tests/cli/test/test_test.py"
+
+    # Dependency/versioning errors in the CLI tests, only seem to show up on Darwin
+    # https://github.com/pypa/hatch/issues/1893
+    "tests/cli/env/test_create.py::test_sync_dependencies_pip"
+    "tests/cli/env/test_create.py::test_sync_dependencies_uv"
+    "tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists"
+    "tests/cli/run/test_run.py::TestScriptRunner::test_dependencies"
+    "tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config"
+    "tests/cli/run/test_run.py::test_dependency_hash_checking"
+    "tests/cli/run/test_run.py::test_sync_dependencies"
+    "tests/cli/run/test_run.py::test_sync_project_dependencies"
+    "tests/cli/run/test_run.py::test_sync_project_features"
+    "tests/cli/version/test_version.py::test_no_compatibility_check_if_exists"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "hatch-v([0-9.]+)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Modern, extensible Python project manager";
+    homepage = "https://hatch.pypa.io/latest/";
+    changelog = "https://github.com/pypa/hatch/blob/hatch-v${finalAttrs.version}/docs/history/hatch.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onny ];
+    mainProgram = "hatch";
+  };
+})
diff --git a/pkgs/development/python-modules/hatch/paths.patch b/pkgs/development/python-modules/hatch/paths.patch
new file mode 100644
index 000000000000..51845d3406cb
--- /dev/null
+++ b/pkgs/development/python-modules/hatch/paths.patch
@@ -0,0 +1,58 @@
+diff --git a/src/hatch/env/virtual.py b/src/hatch/env/virtual.py
+index 72605e58..546b6ad1 100644
+--- a/src/hatch/env/virtual.py
++++ b/src/hatch/env/virtual.py
+@@ -108,26 +108,7 @@ class VirtualEnvironment(EnvironmentInterface):
+         if self.explicit_uv_path:
+             return self.explicit_uv_path
+ 
+-        from hatch.env.internal import is_default_environment
+-
+-        env_name = "hatch-uv"
+-        if not (
+-            # Prevent recursive loop
+-            self.name == env_name
+-            # Only if dependencies have been set by the user
+-            or is_default_environment(env_name, self.app.project.config.internal_envs[env_name])
+-        ):
+-            uv_env = self.app.project.get_environment(env_name)
+-            self.app.project.prepare_environment(uv_env)
+-            with uv_env:
+-                return self.platform.modules.shutil.which("uv")
+-
+-        import sysconfig
+-
+-        scripts_dir = sysconfig.get_path("scripts")
+-        old_path = os.environ.get("PATH", os.defpath)
+-        new_path = f"{scripts_dir}{os.pathsep}{old_path}"
+-        return self.platform.modules.shutil.which("uv", path=new_path)
++        return "@uv@"
+ 
+     @cached_property
+     def distributions(self) -> InstalledDistributions:
+diff --git a/src/hatch/venv/core.py b/src/hatch/venv/core.py
+index d8c6379e..874f8936 100644
+--- a/src/hatch/venv/core.py
++++ b/src/hatch/venv/core.py
+@@ -131,7 +131,7 @@ class TempVirtualEnv(VirtualEnv):
+ 
+ class UVVirtualEnv(VirtualEnv):
+     def create(self, python, *, allow_system_packages=False):
+-        command = [os.environ.get("HATCH_UV", "uv"), "venv", str(self.directory), "--python", python]
++        command = [os.environ.get("HATCH_UV", "@uv@"), "venv", str(self.directory), "--python", python]
+         if allow_system_packages:
+             command.append("--system-site-packages")
+ 
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 44681a10..d7e91d36 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -205,7 +205,7 @@ def python_on_path():
+ 
+ @pytest.fixture(scope="session", autouse=True)
+ def uv_on_path():
+-    return shutil.which("uv")
++    return "@uv@"
+ 
+ 
+ @pytest.fixture(scope="session")
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c100206eae07..884d8c9c8a35 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6900,6 +6900,8 @@ self: super: with self; {
 
   hatasmota = callPackage ../development/python-modules/hatasmota { };
 
+  hatch = callPackage ../development/python-modules/hatch/default.nix { };
+
   hatch-autorun = callPackage ../development/python-modules/hatch-autorun { };
 
   hatch-babel = callPackage ../development/python-modules/hatch-babel { };
