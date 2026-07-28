From: "Vinetos" <contact+git@vinetos.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aodhclient: 3.10.1 -> 3.11.0, rename from python3Packages.python-aodhclient to match python metadata
Date: Tue, 28 Jul 2026 15:06:32 +0000
Message-ID: <546717.patch.67f977d6c079@nixpkgs.nixlore.dev>
In-Reply-To: <546717@nixpkgs.nixlore.dev>
References: <546717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546717/commits/67f977d6c07907c939499262e36519fac6ca0947
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #546708
---
 .../python-modules/aodhclient/default.nix     | 102 ++++++++++++++++++
 .../aodhclient/fix-pyproject.patch            |  18 ++++
 .../python-aodhclient/default.nix             | 102 ------------------
 .../python-aodhclient/fix-pyproject.patch     |  18 ----
 .../python-openstackclient/default.nix        |   4 +-
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   4 +-
 7 files changed, 125 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/development/python-modules/aodhclient/default.nix
 create mode 100644 pkgs/development/python-modules/aodhclient/fix-pyproject.patch
 delete mode 100644 pkgs/development/python-modules/python-aodhclient/default.nix
 delete mode 100644 pkgs/development/python-modules/python-aodhclient/fix-pyproject.patch

diff --git a/pkgs/development/python-modules/aodhclient/default.nix b/pkgs/development/python-modules/aodhclient/default.nix
new file mode 100644
index 000000000000..49bcde20b2cc
--- /dev/null
+++ b/pkgs/development/python-modules/aodhclient/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pbr,
+  setuptools,
+
+  # direct
+  cliff,
+  osc-lib,
+  oslo-i18n,
+  oslo-serialization,
+  oslo-utils,
+  osprofiler,
+  keystoneauth1,
+  pyparsing,
+
+  # tests
+  stestrCheckHook,
+  versionCheckHook,
+  openstacksdk,
+  oslotest,
+  tempest,
+  testtools,
+  pifpaf,
+
+  # docs
+  sphinxHook,
+  openstackdocstheme,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aodhclient";
+  version = "3.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "python-aodhclient";
+    tag = finalAttrs.version;
+    hash = "sha256-vyrs7QewZknxB1fovZQRhOJe3G9J5YEN4cIHeLrnvrU=";
+  };
+
+  env.PBR_VERSION = finalAttrs.version;
+
+  build-system = [
+    pbr
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    openstackdocstheme
+    sphinxHook
+  ];
+
+  sphinxBuilders = [ "man" ];
+
+  patches = [
+    ./fix-pyproject.patch
+  ];
+
+  dependencies = [
+    cliff
+    keystoneauth1
+    osc-lib
+    oslo-i18n
+    oslo-serialization
+    oslo-utils
+    osprofiler
+    pbr
+    pyparsing
+  ];
+
+  nativeCheckInputs = [
+    stestrCheckHook
+    openstacksdk
+    oslotest
+    tempest
+    testtools
+    pifpaf
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  pythonImportsCheck = [
+    "aodhclient"
+    "aodhclient.v2"
+    "aodhclient.tests"
+    "aodhclient.tests.functional"
+    "aodhclient.tests.unit"
+  ];
+
+  meta = {
+    description = "Client library for OpenStack AOodh API";
+    homepage = "https://docs.openstack.org/python-aodhclient/latest/";
+    downloadPage = "https://github.com/openstack/python-aodhclient/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    mainProgram = "aodh";
+    teams = [ lib.teams.openstack ];
+  };
+})
diff --git a/pkgs/development/python-modules/aodhclient/fix-pyproject.patch b/pkgs/development/python-modules/aodhclient/fix-pyproject.patch
new file mode 100644
index 000000000000..2e441e8a6c94
--- /dev/null
+++ b/pkgs/development/python-modules/aodhclient/fix-pyproject.patch
@@ -0,0 +1,18 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 877242f..b5707c0 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -33,10 +33,9 @@ classifiers = [
+ Homepage = "https://docs.openstack.org/python-aodhclient"
+ Repository = "https://opendev.org/openstack/python-aodhclient"
+ 
+-[tool.setuptools]
+-packages = [
+-    "aodhclient"
+-]
++[tool.setuptools.packages.find]
++where = ["."]
++include = ["aodhclient*"]
+ 
+ [project.scripts]
+ aodh = "aodhclient.shell:main"
diff --git a/pkgs/development/python-modules/python-aodhclient/default.nix b/pkgs/development/python-modules/python-aodhclient/default.nix
deleted file mode 100644
index f810ef9fc00e..000000000000
--- a/pkgs/development/python-modules/python-aodhclient/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pbr,
-  setuptools,
-
-  # direct
-  cliff,
-  osc-lib,
-  oslo-i18n,
-  oslo-serialization,
-  oslo-utils,
-  osprofiler,
-  keystoneauth1,
-  pyparsing,
-
-  # tests
-  stestrCheckHook,
-  versionCheckHook,
-  openstacksdk,
-  oslotest,
-  tempest,
-  testtools,
-  pifpaf,
-
-  # docs
-  sphinxHook,
-  openstackdocstheme,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "python-aodhclient";
-  version = "3.10.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "openstack";
-    repo = "python-aodhclient";
-    tag = finalAttrs.version;
-    hash = "sha256-xm42ZicdBxxm4LTDHPhEIeNU6evBZtp2PGvGy6V2t8c=";
-  };
-
-  env.PBR_VERSION = finalAttrs.version;
-
-  build-system = [
-    pbr
-    setuptools
-  ];
-
-  nativeBuildInputs = [
-    openstackdocstheme
-    sphinxHook
-  ];
-
-  sphinxBuilders = [ "man" ];
-
-  patches = [
-    ./fix-pyproject.patch
-  ];
-
-  dependencies = [
-    cliff
-    keystoneauth1
-    osc-lib
-    oslo-i18n
-    oslo-serialization
-    oslo-utils
-    osprofiler
-    pbr
-    pyparsing
-  ];
-
-  nativeCheckInputs = [
-    stestrCheckHook
-    openstacksdk
-    oslotest
-    tempest
-    testtools
-    pifpaf
-  ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  pythonImportsCheck = [
-    "aodhclient"
-    "aodhclient.v2"
-    "aodhclient.tests"
-    "aodhclient.tests.functional"
-    "aodhclient.tests.unit"
-  ];
-
-  meta = {
-    description = "Client library for OpenStack AOodh API";
-    homepage = "https://docs.openstack.org/python-aodhclient/latest/";
-    downloadPage = "https://github.com/openstack/python-aodhclientz /releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    mainProgram = "aodh";
-    teams = [ lib.teams.openstack ];
-  };
-})
diff --git a/pkgs/development/python-modules/python-aodhclient/fix-pyproject.patch b/pkgs/development/python-modules/python-aodhclient/fix-pyproject.patch
deleted file mode 100644
index 2e441e8a6c94..000000000000
--- a/pkgs/development/python-modules/python-aodhclient/fix-pyproject.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 877242f..b5707c0 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -33,10 +33,9 @@ classifiers = [
- Homepage = "https://docs.openstack.org/python-aodhclient"
- Repository = "https://opendev.org/openstack/python-aodhclient"
- 
--[tool.setuptools]
--packages = [
--    "aodhclient"
--]
-+[tool.setuptools.packages.find]
-+where = ["."]
-+include = ["aodhclient*"]
- 
- [project.scripts]
- aodh = "aodhclient.shell:main"
diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index 5a008c978161..a9ac07f09333 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -9,7 +9,7 @@
   osc-lib,
   osc-placement,
   pbr,
-  python-aodhclient,
+  aodhclient,
   python-barbicanclient,
   python-cinderclient,
   python-designateclient,
@@ -98,8 +98,8 @@ buildPythonPackage (finalAttrs: {
   optional-dependencies = {
     # See https://github.com/openstack/python-openstackclient/blob/master/doc/source/contributor/plugins.rst
     cli-plugins = [
+      aodhclient
       osc-placement
-      python-aodhclient
       python-barbicanclient
       python-designateclient
       python-heatclient
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0dc1ed1a1f68..d5d25162c6ca 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -547,6 +547,7 @@ mapAliases {
   pytestcov = throw "'pytestcov' has been renamed to/replaced by 'pytest-cov'"; # Converted to throw 2025-10-29
   pytestquickcheck = throw "'pytestquickcheck' has been renamed to/replaced by 'pytest-quickcheck'"; # Converted to throw 2025-10-29
   pytestrunner = throw "'pytestrunner' has been renamed to/replaced by 'pytest-runner'"; # Converted to throw 2025-10-29
+  python-aodhclient = aodhclient; # added 2026-07-28
   python-bring-api = throw "python-bring-api was removed because Home Assistant switched to bring-api"; # added 2025-10-03
   python-clementine-remote = throw "'python-clementine-remote' was removed because Home Assistant droppped the integration"; # Added 2026-06-04
   python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89cded2a4bcb..a1fbd10da26e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1179,6 +1179,8 @@ self: super: with self; {
 
   aocd-example-parser = callPackage ../development/python-modules/aocd-example-parser { };
 
+  aodhclient = callPackage ../development/python-modules/aodhclient { };
+
   apache-beam = callPackage ../development/python-modules/apache-beam { };
 
   apache-tvm-ffi = callPackage ../development/python-modules/apache-tvm-ffi { };
@@ -16348,8 +16350,6 @@ self: super: with self; {
 
   python-aidot = callPackage ../development/python-modules/python-aidot { };
 
-  python-aodhclient = callPackage ../development/python-modules/python-aodhclient { };
-
   python-apt = callPackage ../development/python-modules/python-apt { };
 
   python-arango = callPackage ../development/python-modules/python-arango { };
