From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] python3Packages.pkg-resources-backport: init at 1.0.1
Date: Tue, 18 Aug 2026 15:18:08 +0000
Message-ID: <553966.patch.ee6f42e56032@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/ee6f42e560323cc79bc62999e2520d99a7bb13d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Snapshot of last pkg_resources module from setuptools

https://pypi.org/project/pkg-resources-backport
---
 .../pkg-resources-backport/default.nix        | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/pkg-resources-backport/default.nix

diff --git a/pkgs/development/python-modules/pkg-resources-backport/default.nix b/pkgs/development/python-modules/pkg-resources-backport/default.nix
new file mode 100644
index 000000000000..b6a4c3e65df2
--- /dev/null
+++ b/pkgs/development/python-modules/pkg-resources-backport/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  build,
+  buildPythonPackage,
+  fetchPypi,
+  filelock,
+  ini2toml,
+  jaraco-envs,
+  jaraco-path,
+  jaraco-test,
+  nix-update-script,
+  packaging,
+  pip,
+  pyproject-hooks,
+  pytest-subprocess,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+  setuptools,
+  tomli-w,
+  virtualenv,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pkg-resources-backport";
+  version = "1.0.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "pkg_resources_backport";
+    inherit (finalAttrs) version;
+    hash = "sha256-M4wkI+YhPIEPP8LN+yi6q87ikZRDpritDjdirWyuPzw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ setuptools ];
+
+  nativeCheckInputs = [
+    build
+    filelock
+    ini2toml
+    jaraco-envs
+    jaraco-path
+    jaraco-test
+    packaging
+    pip
+    pyproject-hooks
+    pytestCheckHook
+    pytest-subprocess
+    pytest-timeout
+    pytest-xdist
+    tomli-w
+    virtualenv
+    wheel
+  ];
+
+  pythonImportsCheck = [ "pkg_resources" ];
+
+  disabledTests = [
+    "test_get_cache_path"
+    "test_resource_filename_rewrites_on_change"
+    "test_interop_pkg_resources_iter_entry_points"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Snapshot of last pkg_resources module from setuptools";
+    homepage = "https://pypi.org/project/pkg-resources-backport";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06b5b5ad41ac..6360fe3ec713 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13574,6 +13574,8 @@ self: super: with self; {
 
   pkg-about = callPackage ../development/python-modules/pkg-about { };
 
+  pkg-resources-backport = callPackage ../development/python-modules/pkg-resources-backport { };
+
   pkgconfig = callPackage ../development/python-modules/pkgconfig { };
 
   pkginfo = callPackage ../development/python-modules/pkginfo { };
