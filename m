From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devpi: various compatibility changes
Date: Sat, 28 Feb 2026 00:11:00 +0000
Message-ID: <495035.patch.6733ac8b14e7@nixpkgs.nixlore.dev>
In-Reply-To: <495035@nixpkgs.nixlore.dev>
References: <495035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495035/commits/6733ac8b14e753864cdc44b340c9490e29653fcc
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- convert devpi-server to a packages
- user toPythonApplication for devpi-server
- remove `setuptools_changelog_shortener` in `postPatch` due to build
  issues: faulty "missing dependencies" error
- re-enable for wider range of Python versions
---
 .../python-modules/devpi-common/default.nix   |   7 +-
 .../python-modules/devpi-ldap/default.nix     |  12 +-
 .../python-modules/devpi-server/default.nix   | 136 ++++++++++++++++++
 .../python-modules/devpi-web/default.nix      |  19 ++-
 .../tools/devpi-server/default.nix            | 133 -----------------
 pkgs/top-level/all-packages.nix               |   2 +-
 pkgs/top-level/python-packages.nix            |   2 +
 7 files changed, 163 insertions(+), 148 deletions(-)
 create mode 100644 pkgs/development/python-modules/devpi-server/default.nix
 delete mode 100644 pkgs/development/tools/devpi-server/default.nix

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 9612d04024aa..7b1b48d48ec1 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -6,7 +6,6 @@
   packaging-legacy,
   pytestCheckHook,
   requests,
-  setuptools-changelog-shortener,
   setuptools,
   tomli,
   nix-update-script,
@@ -26,9 +25,13 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/common";
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "setuptools_changelog_shortener"' ""
+  '';
+
   build-system = [
     setuptools
-    setuptools-changelog-shortener
   ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index d5cb45aa8995..68fa4c40efd8 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -8,10 +8,8 @@
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
-  pythonAtLeast,
   pyyaml,
   setuptools,
-  setuptools-changelog-shortener,
   webtest,
 }:
 
@@ -20,8 +18,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.1.1-unstable-2026-01-22";
   pyproject = true;
 
-  # build-system broken for 3.14, package incompatible <3.13
-  disabled = pythonOlder "3.13" || pythonAtLeast "3.14";
+  # some transitive deps incompatible <3.12
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "devpi";
@@ -30,9 +28,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-2LpreWmG6WMRrc5L7ylSej5Ce6VhfNDAW2eoJ76D49o=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "setuptools_changelog_shortener"' ""
+  '';
+
   build-system = [
     setuptools
-    setuptools-changelog-shortener
   ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/devpi-server/default.nix b/pkgs/development/python-modules/devpi-server/default.nix
new file mode 100644
index 000000000000..cbb4a845a21d
--- /dev/null
+++ b/pkgs/development/python-modules/devpi-server/default.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  gitUpdater,
+  aiohttp,
+  appdirs,
+  beautifulsoup4,
+  defusedxml,
+  devpi-common,
+  execnet,
+  itsdangerous,
+  nginx,
+  packaging,
+  passlib,
+  platformdirs,
+  pluggy,
+  py,
+  httpx,
+  pyramid,
+  pytest-asyncio,
+  pytestCheckHook,
+  repoze-lru,
+  setuptools,
+  strictyaml,
+  waitress,
+  webtest,
+  testers,
+  devpi-server,
+  nixosTests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "devpi-server";
+  version = "6.19.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "devpi";
+    repo = "devpi";
+    tag = "server-${finalAttrs.version}";
+    hash = "sha256-YFY2iLnORzFxnfGYU2kCpJL8CZi+lALIkL1bRpfd4NE=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/server";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "setuptools_changelog_shortener"' ""
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    appdirs
+    defusedxml
+    devpi-common
+    execnet
+    itsdangerous
+    packaging
+    passlib
+    platformdirs
+    pluggy
+    pyramid
+    repoze-lru
+    setuptools
+    strictyaml
+    waitress
+    py
+    httpx
+  ]
+  ++ passlib.optional-dependencies.argon2;
+
+  nativeCheckInputs = [
+    beautifulsoup4
+    nginx
+    py
+    pytest-asyncio
+    pytestCheckHook
+    webtest
+  ];
+
+  # root_passwd_hash tries to write to store
+  # TestMirrorIndexThings tries to write to /var through ngnix
+  # nginx tests try to write to /var
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+    export HOME=$TMPDIR
+  '';
+  pytestFlags = [
+    "-rfsxX"
+  ];
+  enabledTestPaths = [
+    "./test_devpi_server"
+  ];
+  disabledTestPaths = [
+    "test_devpi_server/test_nginx_replica.py"
+    "test_devpi_server/test_streaming_nginx.py"
+    "test_devpi_server/test_streaming_replica_nginx.py"
+  ];
+  disabledTests = [
+    "test_fetch_later_deleted" # incompatible with newer pytest
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [
+    "devpi_server"
+  ];
+
+  # devpi uses a monorepo for server, common, client and web
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "server-";
+  };
+
+  passthru.tests = {
+    devpi-server = nixosTests.devpi-server;
+    version = testers.testVersion {
+      package = devpi-server;
+    };
+  };
+
+  meta = {
+    homepage = "http://doc.devpi.net";
+    description = "Github-style pypi index server and packaging meta tool";
+    changelog = "https://github.com/devpi/devpi/blob/${finalAttrs.src.tag}/server/CHANGELOG";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      confus
+      makefu
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
index e6c6466ac414..e2af9309a7f0 100644
--- a/pkgs/development/python-modules/devpi-web/default.nix
+++ b/pkgs/development/python-modules/devpi-web/default.nix
@@ -8,17 +8,15 @@
   devpi-server,
   docutils,
   fetchFromGitHub,
-  nix-update-script,
+  gitUpdater,
   pygments,
   pyramid,
   pyramid-chameleon,
   pytest-cov-stub,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
   readme-renderer,
   setuptools,
-  setuptools-changelog-shortener,
   tomli,
   webtest,
   whoosh,
@@ -38,13 +36,17 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/web";
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "setuptools_changelog_shortener"' ""
+  '';
+
   build-system = [
     setuptools
-    setuptools-changelog-shortener
   ];
 
-  # build-system broken for 3.14, package incompatible <3.13
-  disabled = pythonOlder "3.13" || pythonAtLeast "3.14";
+  # some transitive deps incompatible <3.12
+  disabled = pythonOlder "3.12";
 
   dependencies = [
     attrs
@@ -70,7 +72,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "devpi_web" ];
 
-  passthru.updateScript = nix-update-script { };
+  # devpi uses a monorepo for server, common, client and web
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "web-";
+  };
 
   meta = {
     homepage = "https://github.com/devpi/devpi";
diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
deleted file mode 100644
index 4463adc31f87..000000000000
--- a/pkgs/development/tools/devpi-server/default.nix
+++ /dev/null
@@ -1,133 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonApplication,
-  gitUpdater,
-  aiohttp,
-  appdirs,
-  beautifulsoup4,
-  defusedxml,
-  devpi-common,
-  execnet,
-  itsdangerous,
-  nginx,
-  packaging,
-  passlib,
-  platformdirs,
-  pluggy,
-  py,
-  httpx,
-  pyramid,
-  pytest-asyncio,
-  pytestCheckHook,
-  repoze-lru,
-  setuptools,
-  setuptools-changelog-shortener,
-  strictyaml,
-  waitress,
-  webtest,
-  testers,
-  devpi-server,
-  nixosTests,
-}:
-
-buildPythonApplication (finalAttrs: {
-  pname = "devpi-server";
-  version = "6.19.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "devpi";
-    repo = "devpi";
-    tag = "server-${finalAttrs.version}";
-    hash = "sha256-YFY2iLnORzFxnfGYU2kCpJL8CZi+lALIkL1bRpfd4NE=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/server";
-
-  build-system = [
-    setuptools
-    setuptools-changelog-shortener
-  ];
-
-  dependencies = [
-    aiohttp
-    appdirs
-    defusedxml
-    devpi-common
-    execnet
-    itsdangerous
-    packaging
-    passlib
-    platformdirs
-    pluggy
-    pyramid
-    repoze-lru
-    setuptools
-    strictyaml
-    waitress
-    py
-    httpx
-  ]
-  ++ passlib.optional-dependencies.argon2;
-
-  nativeCheckInputs = [
-    beautifulsoup4
-    nginx
-    py
-    pytest-asyncio
-    pytestCheckHook
-    webtest
-  ];
-
-  # root_passwd_hash tries to write to store
-  # TestMirrorIndexThings tries to write to /var through ngnix
-  # nginx tests try to write to /var
-  preCheck = ''
-    export PATH=$PATH:$out/bin
-    export HOME=$TMPDIR
-  '';
-  pytestFlags = [
-    "-rfsxX"
-  ];
-  enabledTestPaths = [
-    "./test_devpi_server"
-  ];
-  disabledTestPaths = [
-    "test_devpi_server/test_nginx_replica.py"
-    "test_devpi_server/test_streaming_nginx.py"
-    "test_devpi_server/test_streaming_replica_nginx.py"
-  ];
-  disabledTests = [
-    "test_fetch_later_deleted" # incompatible with newer pytest
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  pythonImportsCheck = [
-    "devpi_server"
-  ];
-
-  passthru.tests = {
-    devpi-server = nixosTests.devpi-server;
-    version = testers.testVersion {
-      package = devpi-server;
-    };
-  };
-
-  # devpi uses a monorepo for server, common, client and web
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "server-";
-  };
-
-  meta = {
-    homepage = "http://doc.devpi.net";
-    description = "Github-style pypi index server and packaging meta tool";
-    changelog = "https://github.com/devpi/devpi/blob/${finalAttrs.src.tag}/server/CHANGELOG";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      confus
-      makefu
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5313571aec8e..f403cf4b71fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3815,7 +3815,7 @@ with pkgs;
     llvmPackages = crystal.llvmPackages;
   };
 
-  devpi-server = python3Packages.callPackage ../development/tools/devpi-server { };
+  devpi-server = python3Packages.toPythonApplication python3Packages.devpi-server;
 
   dprint-plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7acc4ffbebe..01141a9987fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3856,6 +3856,8 @@ self: super: with self; {
 
   devpi-ldap = callPackage ../development/python-modules/devpi-ldap { };
 
+  devpi-server = callPackage ../development/python-modules/devpi-server { };
+
   devpi-web = callPackage ../development/python-modules/devpi-web { };
 
   devtools = callPackage ../development/python-modules/devtools { };
