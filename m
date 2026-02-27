From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] devpi-server: extract underlying python library
Date: Fri, 27 Feb 2026 19:15:40 +0000
Message-ID: <494912.patch.42977ec89201@nixpkgs.nixlore.dev>
In-Reply-To: <494912@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912/commits/42977ec89201769f2813a2c50764002360700446
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/devpi-server/default.nix   | 145 ++++++++++++++++++
 .../tools/devpi-server/default.nix            | 133 ----------------
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 147 insertions(+), 135 deletions(-)
 create mode 100644 pkgs/development/python-modules/devpi-server/default.nix
 delete mode 100644 pkgs/development/tools/devpi-server/default.nix

diff --git a/pkgs/development/python-modules/devpi-server/default.nix b/pkgs/development/python-modules/devpi-server/default.nix
new file mode 100644
index 000000000000..d42ef6a3766d
--- /dev/null
+++ b/pkgs/development/python-modules/devpi-server/default.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  aiohttp,
+  appdirs,
+  defusedxml,
+  devpi-common,
+  execnet,
+  httpx,
+  itsdangerous,
+  packaging,
+  passlib,
+  platformdirs,
+  pluggy,
+  py,
+  pyramid,
+  repoze-lru,
+  strictyaml,
+  waitress,
+
+  # tests
+  beautifulsoup4,
+  nginx,
+  packaging-legacy,
+  pytest-asyncio,
+  pytestCheckHook,
+  webtest,
+
+  # passthru
+  devpi-server,
+  gitUpdater,
+  nixosTests,
+  testers,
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
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools_changelog_shortener",' ""
+  '';
+
+  sourceRoot = "${finalAttrs.src.name}/server";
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
+    httpx
+    itsdangerous
+    packaging
+    passlib
+    platformdirs
+    pluggy
+    py
+    pyramid
+    repoze-lru
+    setuptools
+    strictyaml
+    waitress
+  ]
+  ++ passlib.optional-dependencies.argon2;
+
+  nativeCheckInputs = [
+    beautifulsoup4
+    nginx
+    packaging-legacy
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
+  passthru.tests = {
+    devpi-server = nixosTests.devpi-server;
+    version = testers.testVersion {
+      package = devpi-server;
+    };
+  };
+
+  # devpi uses a monorepo for server, common, client and web
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "server-";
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
index b7fc449cbfe4..63e6f33aafda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3822,8 +3822,6 @@ with pkgs;
     llvmPackages = crystal.llvmPackages;
   };
 
-  devpi-server = python3Packages.callPackage ../development/tools/devpi-server { };
-
   dprint-plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });
 
   reaction-plugins = reaction.passthru.plugins;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e707fbef7e0e..15ffa774fb72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3856,6 +3856,8 @@ self: super: with self; {
 
   devpi-ldap = callPackage ../development/python-modules/devpi-ldap { };
 
+  devpi-server = callPackage ../development/python-modules/devpi-server { };
+
   devtools = callPackage ../development/python-modules/devtools { };
 
   dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
