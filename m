From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cyclonedds: rename from cyclonedds-python
Date: Wed, 25 Nov 2026 20:24:47 +0000
Message-ID: <593263.patch.a9283ebf2c02@nixpkgs.nixlore.dev>
In-Reply-To: <593263@nixpkgs.nixlore.dev>
References: <593263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593263/commits/a9283ebf2c02f174d1d77211f388b512c1d5cea8
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project publishes the distribution as `cyclonedds` (see
`name=package` in setup.py), not `cyclonedds-python`. pythonMetadataCheckPhase
resolves the distribution by pname, so it failed the build with
PackageNotFoundError. Rename the package to match the upstream distribution
name and add a deprecated alias for the old name.
---
 .../cyclonedds-python/default.nix             | 66 -------------------
 .../python-modules/cyclonedds/default.nix     | 66 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 68 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cyclonedds-python/default.nix
 create mode 100644 pkgs/development/python-modules/cyclonedds/default.nix

diff --git a/pkgs/development/python-modules/cyclonedds-python/default.nix b/pkgs/development/python-modules/cyclonedds-python/default.nix
deleted file mode 100644
index 09c15f57c906..000000000000
--- a/pkgs/development/python-modules/cyclonedds-python/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  cyclonedds,
-  setuptools,
-  rich-click,
-
-  pytestCheckHook,
-  pytest-asyncio,
-  pytest-mock,
-  pytest-cov-stub,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "cyclonedds-python";
-  version = "11.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "eclipse-cyclonedds";
-    repo = "cyclonedds-python";
-    tag = version;
-    hash = "sha256-kHAk2cJOMkCcP4Zje28Ew0B1/dHCJsz5KC5SJqXJj2o=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-        --replace-fail "pytest-cov" ""
-  '';
-
-  disabledTests = lib.optionals (!pythonOlder "3.13") [
-    "test_dynamic_subscribe_complex"
-    "test_dynamic_publish_complex"
-  ];
-
-  build-system = [ setuptools ];
-
-  buildInputs = [ cyclonedds ];
-
-  dependencies = [ rich-click ];
-
-  env.CYCLONEDDS_HOME = "${cyclonedds.out}";
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-    pytest-mock
-    pytest-cov-stub
-  ];
-
-  disabled = (!pythonOlder "3.14");
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    description = "Python binding for Eclipse Cyclone DDS";
-    homepage = "https://github.com/eclipse-cyclonedds/cyclonedds-python";
-    changelog = "https://github.com/eclipse-cyclonedds/cyclonedds-python/releases/tag/${version}";
-    license = lib.licenses.epl20;
-    maintainers = with lib.maintainers; [ kvik ];
-  };
-}
diff --git a/pkgs/development/python-modules/cyclonedds/default.nix b/pkgs/development/python-modules/cyclonedds/default.nix
new file mode 100644
index 000000000000..b766f4518098
--- /dev/null
+++ b/pkgs/development/python-modules/cyclonedds/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  cyclonedds,
+  setuptools,
+  rich-click,
+
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-mock,
+  pytest-cov-stub,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "cyclonedds";
+  version = "11.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "eclipse-cyclonedds";
+    repo = "cyclonedds-python";
+    tag = version;
+    hash = "sha256-kHAk2cJOMkCcP4Zje28Ew0B1/dHCJsz5KC5SJqXJj2o=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+        --replace-fail "pytest-cov" ""
+  '';
+
+  disabledTests = lib.optionals (!pythonOlder "3.13") [
+    "test_dynamic_subscribe_complex"
+    "test_dynamic_publish_complex"
+  ];
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ cyclonedds ];
+
+  dependencies = [ rich-click ];
+
+  env.CYCLONEDDS_HOME = "${cyclonedds.out}";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-mock
+    pytest-cov-stub
+  ];
+
+  disabled = (!pythonOlder "3.14");
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Python binding for Eclipse Cyclone DDS";
+    homepage = "https://github.com/eclipse-cyclonedds/cyclonedds-python";
+    changelog = "https://github.com/eclipse-cyclonedds/cyclonedds-python/releases/tag/${version}";
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [ kvik ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index adec70215159..437c7849c543 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -186,6 +186,7 @@ mapAliases {
   crontab = throw "'crontab' has been removed, migrate to either 'python-crontab' or 'parse-crontab'"; # Added 2026-08-25
   cx_Freeze = throw "'cx_Freeze' has been renamed to/replaced by 'cx-freeze'"; # Converted to throw 2025-10-29
   cx_oracle = throw "'cx_oracle' has been renamed to/replaced by 'cx-oracle'"; # Converted to throw 2025-10-29
+  cyclonedds-python = cyclonedds; # added 2026-11-25
   cypherpunkpay = throw "'cypherpunkpay' was removed because it is abandoned upstream"; # added 2026-11-03
   dalle-mini = throw "'dalle-mini' has been removed due to lack of upstream maintenance"; # added 2026-02-26
   dask-yarn = throw "'dask-yarn' has been removed due to lack of upstream maintenance"; # added 2026-07-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..82deded4e439 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4029,7 +4029,7 @@ self: super: with self; {
 
   cycler = callPackage ../development/python-modules/cycler { };
 
-  cyclonedds-python = callPackage ../development/python-modules/cyclonedds-python { };
+  cyclonedds = callPackage ../development/python-modules/cyclonedds { inherit (pkgs) cyclonedds; };
 
   cyclonedx-python-lib = callPackage ../development/python-modules/cyclonedx-python-lib { };
 
