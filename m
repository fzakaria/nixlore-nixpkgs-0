From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.pkg-resources-backport: init at 1.0.1
Date: Wed, 19 Aug 2026 10:14:48 +0000
Message-ID: <554240.patch.ecb56947b6c2@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/ecb56947b6c27137e1b81487f503e953ecf0baeb
X-GitHub-Login: MaxwellDupre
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
index d3547e3cf74c..3f55fca156bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13576,6 +13576,8 @@ self: super: with self; {
 
   pkg-about = callPackage ../development/python-modules/pkg-about { };
 
+  pkg-resources-backport = callPackage ../development/python-modules/pkg-resources-backport { };
+
   pkgconfig = callPackage ../development/python-modules/pkgconfig { };
 
   pkginfo = callPackage ../development/python-modules/pkginfo { };
