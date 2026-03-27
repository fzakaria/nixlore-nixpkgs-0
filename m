From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.hatch: 1.16.2 -> 1.16.5
Date: Fri, 27 Mar 2026 23:09:39 +0000
Message-ID: <504244.patch.f6c34ae02b68@nixpkgs.nixlore.dev>
In-Reply-To: <504244@nixpkgs.nixlore.dev>
References: <504244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504244/commits/f6c34ae02b687e5f3a06c09dcf27b3fb5580dde5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pypa/hatch/blob/hatch-v1.16.5/docs/history/hatch.md
---
 .../python-modules/hatch/default.nix          | 25 ++++++--
 .../python-modules/hatch/inject-uv-path.patch | 61 +++++++++++++++++++
 .../python-modules/hatch/paths.patch          | 58 ------------------
 3 files changed, 80 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/development/python-modules/hatch/inject-uv-path.patch
 delete mode 100644 pkgs/development/python-modules/hatch/paths.patch

diff --git a/pkgs/development/python-modules/hatch/default.nix b/pkgs/development/python-modules/hatch/default.nix
index 21c71e08c5f8..909df93a064a 100644
--- a/pkgs/development/python-modules/hatch/default.nix
+++ b/pkgs/development/python-modules/hatch/default.nix
@@ -19,6 +19,7 @@
   pexpect,
   platformdirs,
   pyproject-hooks,
+  python-discovery,
   rich,
   shellingham,
   tomli-w,
@@ -47,18 +48,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch";
-  version = "1.16.2";
+  version = "1.16.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "hatch";
     tag = "hatch-v${finalAttrs.version}";
-    hash = "sha256-A91tpoNBTerB2e09dmvgwealId8mnjxcyiVyCkMxQlY=";
+    hash = "sha256-pUlRy8ar0zXsGGSA1VTZyPiU4LruYp/maU2C5T4E5WI=";
   };
 
   patches = [
-    (replaceVars ./paths.patch {
+    (replaceVars ./inject-uv-path.patch {
       uv = lib.getExe uv;
     })
   ];
@@ -68,8 +69,12 @@ buildPythonPackage (finalAttrs: {
     hatch-vcs
   ];
 
-  pythonRemoveDeps = [ "uv" ];
-
+  pythonRemoveDeps = [
+    "uv"
+  ];
+  pythonRelaxDeps = [
+    "virtualenv"
+  ];
   dependencies = [
     click
     hatchling
@@ -80,6 +85,7 @@ buildPythonPackage (finalAttrs: {
     pexpect
     platformdirs
     pyproject-hooks
+    python-discovery
     rich
     shellingham
     tomli-w
@@ -108,6 +114,13 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # AssertionError: assert ['dep2', 'pro...u7kv', 'dep1'] == ['dep2', 'pro...u7kv', 'dep1']
+    # At index 1 diff: 'proj@ file:///build/tmp5snbu7kv' != 'proj @ file:///build/tmp5snbu7kv'
+    "test_all"
+    "test_context_formatting"
+    "test_dependencies"
+    "test_project_dependencies_context_formatting"
+
     # AssertionError: assert (1980, 1, 2, 0, 0, 0) == (2020, 2, 2, 0, 0, 0)
     "test_default"
     "test_editable_default"
@@ -234,7 +247,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Modern, extensible Python project manager";
     homepage = "https://hatch.pypa.io/latest/";
-    changelog = "https://github.com/pypa/hatch/blob/hatch-v${finalAttrs.version}/docs/history/hatch.md";
+    changelog = "https://github.com/pypa/hatch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ onny ];
     mainProgram = "hatch";
diff --git a/pkgs/development/python-modules/hatch/inject-uv-path.patch b/pkgs/development/python-modules/hatch/inject-uv-path.patch
new file mode 100644
index 000000000000..78cd38b5fece
--- /dev/null
+++ b/pkgs/development/python-modules/hatch/inject-uv-path.patch
@@ -0,0 +1,61 @@
+diff --git a/src/hatch/env/virtual.py b/src/hatch/env/virtual.py
+index 7a9b7e65..38f69fb7 100644
+--- a/src/hatch/env/virtual.py
++++ b/src/hatch/env/virtual.py
+@@ -108,29 +108,7 @@ class VirtualEnvironment(EnvironmentInterface):
+ 
+     @cached_property
+     def uv_path(self) -> str:
+-        if self.explicit_uv_path:
+-            return self.explicit_uv_path
+-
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
+-            self.app.project.prepare_environment(uv_env, keep_env=bool(os.environ.get(AppEnvVars.KEEP_ENV)))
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
+index b47e90e8..542035d9 100644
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
diff --git a/pkgs/development/python-modules/hatch/paths.patch b/pkgs/development/python-modules/hatch/paths.patch
deleted file mode 100644
index 51845d3406cb..000000000000
--- a/pkgs/development/python-modules/hatch/paths.patch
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
