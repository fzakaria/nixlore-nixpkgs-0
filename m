From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyrejseplan: init at 1.0.9
Date: Mon, 12 Oct 2026 01:57:12 +0000
Message-ID: <573045.patch.e10b0b553c54@nixpkgs.nixlore.dev>
In-Reply-To: <573045@nixpkgs.nixlore.dev>
References: <573045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573045/commits/e10b0b553c540fc888017368cce6152dd68cd677
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrejseplan/default.nix    | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrejseplan/default.nix

diff --git a/pkgs/development/python-modules/pyrejseplan/default.nix b/pkgs/development/python-modules/pyrejseplan/default.nix
new file mode 100644
index 000000000000..65f7f72b6f93
--- /dev/null
+++ b/pkgs/development/python-modules/pyrejseplan/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  build,
+  setuptools,
+  setuptools-scm,
+  wheel,
+  aiohttp,
+  pydantic-xml,
+  requests,
+  urllib3,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyrejseplan";
+  version = "1.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Jawar19";
+    repo = "pyRejseplan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ptbGXm0i2DZlE4/LWVE73d2c0oWjriUlKUv4JbGoua8=";
+  };
+
+  build-system = [
+    build
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  dependencies = [
+    aiohttp
+    pydantic-xml
+    requests
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require network access and an API key.
+    "TestDeparturesAPIClientBasic"
+    "test_get_departures_legacy_fixture"
+  ];
+
+  pythonImportsCheck = [ "py_rejseplan" ];
+
+  meta = {
+    description = "Python interface with Rejseplanen's API 2.0 based on HAFAS";
+    homepage = "https://github.com/Jawar19/pyRejseplan";
+    changelog = "https://github.com/Jawar19/pyRejseplan/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "pyRejseplan";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..bc8db262653f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16087,6 +16087,8 @@ self: super: with self; {
 
   pyregrws = callPackage ../development/python-modules/pyregrws { };
 
+  pyrejseplan = callPackage ../development/python-modules/pyrejseplan { };
+
   pyrender = callPackage ../development/python-modules/pyrender {
     inherit (pkgs) mesa;
   };
