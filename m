From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipx: fix pytest 9 collection error in test_inject.py
Date: Thu, 30 Jul 2026 12:36:44 +0000
Message-ID: <547388.patch.6002cab53d19@nixpkgs.nixlore.dev>
In-Reply-To: <547388@nixpkgs.nixlore.dev>
References: <547388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547388/commits/6002cab53d19aa474398c81ff97ff77fd3213274
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pipx/default.nix           |  2 ++
 .../pipx/fix-pytest-parametrize.patch         | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pipx/fix-pytest-parametrize.patch

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index aa7f44f534ec..77598662bb82 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -117,6 +117,8 @@ buildPythonPackage (finalAttrs: {
       --fish <(register-python-argcomplete pipx --shell fish)
   '';
 
+  patches = [ ./fix-pytest-parametrize.patch ];
+
   pythonImportsCheck = [ "pipx" ];
 
   __structuredAttrs = true;
diff --git a/pkgs/development/python-modules/pipx/fix-pytest-parametrize.patch b/pkgs/development/python-modules/pipx/fix-pytest-parametrize.patch
new file mode 100644
index 000000000000..e9d84e742a34
--- /dev/null
+++ b/pkgs/development/python-modules/pipx/fix-pytest-parametrize.patch
@@ -0,0 +1,31 @@
+diff --git a/tests/test_inject.py b/tests/test_inject.py
+index b477886..0110545 100755
+--- a/tests/test_inject.py
++++ b/tests/test_inject.py
+@@ -10,7 +10,7 @@ from package_info import PKG
+ 
+ # Note that this also checks that packages used in other tests can be injected individually
+ @pytest.mark.parametrize(
+-    "pkg_spec,",
++    "pkg_spec",
+     [
+         PKG["black"]["spec"],
+         PKG["nox"]["spec"],
+@@ -51,7 +51,7 @@ def test_inject_simple_legacy_venv(pipx_temp_env, capsys, metadata_version):
+         assert "Please uninstall and install" in capsys.readouterr().err
+ 
+ 
+-@pytest.mark.parametrize("with_suffix,", [(False,), (True,)])
++@pytest.mark.parametrize("with_suffix", [(False,), (True,)])
+ def test_inject_include_apps(pipx_temp_env, capsys, with_suffix):
+     install_args = []
+     suffix = ""
+@@ -70,7 +70,7 @@ def test_inject_include_apps(pipx_temp_env, capsys, with_suffix):
+ 
+ 
+ @pytest.mark.parametrize(
+-    "with_packages,",
++    "with_packages",
+     [
+         (),  # no extra packages
+         ("black",),  # duplicate from requirements file
