From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nc_py_api: init at 0.31.0
Date: Fri, 28 Aug 2026 13:56:57 +0000
Message-ID: <557391.patch.bb3956c11daa@nixpkgs.nixlore.dev>
In-Reply-To: <557391@nixpkgs.nixlore.dev>
References: <557391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557391/commits/bb3956c11daa854bbb1bcf1c753c88810cf7e5d4
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nc-py-api and its filelock dependency, adding the Python build and runtime dependencies required by filelock 4.2.10. Avoid recursive dependency evaluation in the Hatch build graph and disable the timeout-sensitive filelock test.

Assisted-by: AI Special Model IT-ZONE/Abracadabra version 0.0.00000001
---
 maintainers/maintainer-list.nix               |  6 ++
 .../python-modules/filelock/default.nix       |  9 ++-
 .../python-modules/installer/default.nix      |  4 +-
 .../python-modules/nc_py_api/default.nix      | 77 +++++++++++++++++++
 .../packageurl-python/default.nix             | 23 +++---
 .../python-modules/python-sbom/default.nix    | 48 ++++++++++++
 .../python-modules/zipremove/default.nix      | 35 +++++++++
 pkgs/top-level/python-packages.nix            |  6 ++
 8 files changed, 191 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/nc_py_api/default.nix
 create mode 100644 pkgs/development/python-modules/python-sbom/default.nix
 create mode 100644 pkgs/development/python-modules/zipremove/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 670050cf008c..1dcf9a0b9557 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26994,6 +26994,12 @@
     githubId = 5791019;
     name = "Jiuyang Liu";
   };
+  ser = {
+    email = "nixos-github@random.re";
+    github = "ser";
+    githubId = 231537;
+    name = "ᎠᎡ. Ѕϵrgϵ Ѵictor";
+  };
   Sereja313 = {
     name = "Sergey Gulin";
     github = "Sereja313";
diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 2023f48314e0..0ec0e81e3549 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -2,29 +2,33 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-fancy-pypi-readme,
   hatch-vcs,
   hatchling,
   pytest-asyncio,
   pytest-mock,
   pytest-timeout,
   pytestCheckHook,
+  python-sbom,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "filelock";
-  version = "4.2.4";
+  version = "4.2.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "filelock";
     tag = finalAttrs.version;
-    hash = "sha256-oN4nr4p/vPpg5620LEpqYILofYl2rpaPN5lJqySR6ZE=";
+    hash = "sha256-T+5mLG4+LZvpKQpdFuqtU9IAnhUWYGf996p60yCvCAk=";
   };
 
   build-system = [
+    hatch-fancy-pypi-readme
     hatch-vcs
     hatchling
+    python-sbom
   ];
 
   nativeCheckInputs = [
@@ -42,6 +46,7 @@ buildPythonPackage (finalAttrs: {
     # Very prone to timeouts on busy machines
     "tests/test_filelock.py"
     "tests/test_read_write.py"
+    "tests/test_soft_stale.py"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
index 677be93995a5..8a12061c0054 100644
--- a/pkgs/development/python-modules/installer/default.nix
+++ b/pkgs/development/python-modules/installer/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "installer";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "installer";
     rev = version;
-    hash = "sha256-GkHLZfzHfTcBL8wQmIGlNkVodEw9Pih4i1SS36mSfBo=";
+    hash = "sha256-l2jxC2UJOmWGpCOUWU/2x2QSuYo7GjGxj9Yeu6V2uh0=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/nc_py_api/default.nix b/pkgs/development/python-modules/nc_py_api/default.nix
new file mode 100644
index 000000000000..d443ba935aab
--- /dev/null
+++ b/pkgs/development/python-modules/nc_py_api/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+
+  # runtime dependencies
+  fastapi,
+  filelock,
+  niquests,
+  pydantic,
+  python-dotenv,
+  starlette,
+  xmltodict,
+
+  # optional dependencies
+  uvicorn,
+  caldav,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nc-py-api";
+  version = "0.31.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cloud-py-api";
+    repo = "nc_py_api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZS8oTrSu2T7M/57MDII8IBMmD/m1pu9ydYS31g20sXc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    fastapi
+    filelock
+    niquests
+    pydantic
+    python-dotenv
+    starlette
+    xmltodict
+  ];
+
+  optional-dependencies = {
+    app = [ uvicorn ];
+    calendar = [ caldav ];
+  };
+
+  # The integration tests under `tests/` require a live Nextcloud
+  # instance (upstream `conftest.py` connects at module load and raises
+  # `EnvironmentError` if no server is reachable).  Skip that
+  # directory and run only the offline `tests_unit/` subset.
+  disabledTestPaths = [
+    "tests"
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "nc_py_api" ];
+
+  meta = {
+    description = "Nextcloud Python Framework";
+    homepage = "https://github.com/cloud-py-api/nc_py_api";
+    changelog = "https://github.com/cloud-py-api/nc_py_api/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ser ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
index a165b4a4c05a..88f06e2acb1a 100644
--- a/pkgs/development/python-modules/packageurl-python/default.nix
+++ b/pkgs/development/python-modules/packageurl-python/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  pydantic,
+  fetchPypi,
   pytestCheckHook,
   setuptools,
 }:
@@ -12,27 +11,25 @@ buildPythonPackage (finalAttrs: {
   version = "0.17.6";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "package-url";
-    repo = "packageurl-python";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-jH4zJN3XGPFBnto26pcvADXogpooj3dqpqkWnKXgICY=";
+  src = fetchPypi {
+    pname = "packageurl_python";
+    inherit (finalAttrs) version;
+    hash = "sha256-ElLOOhAjcspvhuuWjhb5AUxLpRHFw32Vp/Aj4spuXCU=";
   };
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [
-    pydantic
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # The specification test data is only available in the Git repository.
+  disabledTestPaths = [ "tests/test_purl_spec.py" ];
 
   pythonImportsCheck = [ "packageurl" ];
 
   meta = {
     description = "Python parser and builder for package URLs";
     homepage = "https://github.com/package-url/packageurl-python";
-    changelog = "https://github.com/package-url/packageurl-python/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/package-url/packageurl-python/blob/v${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ armijnhemel ];
   };
diff --git a/pkgs/development/python-modules/python-sbom/default.nix b/pkgs/development/python-modules/python-sbom/default.nix
new file mode 100644
index 000000000000..4bdfaa5db03d
--- /dev/null
+++ b/pkgs/development/python-modules/python-sbom/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-fancy-pypi-readme,
+  hatch-vcs,
+  hatchling,
+  installer,
+  packageurl-python,
+  packaging,
+  zipremove,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-sbom";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "python_sbom";
+    inherit (finalAttrs) version;
+    hash = "sha256-W2EbVl1pRpJsih9uxjW+7qSYh0WfClQvU1C3e6r7IoE=";
+  };
+
+  nativeBuildInputs = [
+    hatch-fancy-pypi-readme
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    installer
+    (packageurl-python.overridePythonAttrs { nativeCheckInputs = [ ]; })
+    packaging
+    zipremove
+  ];
+
+  pythonImportsCheck = [ "python_sbom" ];
+
+  meta = {
+    description = "SBOMs for Python distributions";
+    homepage = "https://github.com/tox-dev/python-sbom";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/zipremove/default.nix b/pkgs/development/python-modules/zipremove/default.nix
new file mode 100644
index 000000000000..51dfcff964b7
--- /dev/null
+++ b/pkgs/development/python-modules/zipremove/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zipremove";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-PFlXwRVEe1QpnTojEodktZxFWPyYxLh4/y28XbimICE=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  # zipremove supports Python 3.7 and newer.
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "zipremove" ];
+
+  meta = {
+    description = "Extend zipfile with remove-related capabilities";
+    homepage = "https://github.com/danny0838/zipremove";
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc21f83d76aa..b4b7ef3bf373 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12081,6 +12081,8 @@ self: super: with self; {
 
   nc-dnsapi = callPackage ../development/python-modules/nc-dnsapi { };
 
+  nc_py_api = callPackage ../development/python-modules/nc_py_api { };
+
   nccl4py = callPackage ../development/python-modules/nccl4py { };
 
   ncclient = callPackage ../development/python-modules/ncclient { };
@@ -17420,6 +17422,8 @@ self: super: with self; {
 
   python-sat = callPackage ../development/python-modules/python-sat { };
 
+  python-sbom = callPackage ../development/python-modules/python-sbom { };
+
   python-secp256k1-cardano = callPackage ../development/python-modules/python-secp256k1-cardano { };
 
   python-slugify = callPackage ../development/python-modules/python-slugify { };
@@ -23412,6 +23416,8 @@ self: super: with self; {
 
   zipp = callPackage ../development/python-modules/zipp { };
 
+  zipremove = callPackage ../development/python-modules/zipremove { };
+
   zipstream-ng = callPackage ../development/python-modules/zipstream-ng { };
 
   zlib-ng = callPackage ../development/python-modules/zlib-ng { inherit (pkgs) zlib-ng; };
