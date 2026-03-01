From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] devpi-server: move to "by-name" for later wrapping
Date: Sun, 01 Mar 2026 23:08:33 +0000
Message-ID: <495637.patch.f3fd78548aff@nixpkgs.nixlore.dev>
In-Reply-To: <495637@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637/commits/f3fd78548aff3070eb38ae075c40e9f6589d6137
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

devpi-server is a long-running application that has python plugins.
Due to circular dependencies (the plugins import devpi-server and vice
versa), and because devpi-server is not really useful as a package,
we need to wrap it later so the user can specify plugins without
collisions or infrec.

See how the "xonsh" shell is packaged.
---
 pkgs/by-name/de/devpi-server/unwrapped.nix    | 145 ++++++++++++++++++
 .../python-modules/devpi-server/default.nix   | 145 ------------------
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 146 insertions(+), 146 deletions(-)
 create mode 100644 pkgs/by-name/de/devpi-server/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/devpi-server/default.nix

diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
new file mode 100644
index 000000000000..d42ef6a3766d
--- /dev/null
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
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
diff --git a/pkgs/development/python-modules/devpi-server/default.nix b/pkgs/development/python-modules/devpi-server/default.nix
deleted file mode 100644
index d42ef6a3766d..000000000000
--- a/pkgs/development/python-modules/devpi-server/default.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  aiohttp,
-  appdirs,
-  defusedxml,
-  devpi-common,
-  execnet,
-  httpx,
-  itsdangerous,
-  packaging,
-  passlib,
-  platformdirs,
-  pluggy,
-  py,
-  pyramid,
-  repoze-lru,
-  strictyaml,
-  waitress,
-
-  # tests
-  beautifulsoup4,
-  nginx,
-  packaging-legacy,
-  pytest-asyncio,
-  pytestCheckHook,
-  webtest,
-
-  # passthru
-  devpi-server,
-  gitUpdater,
-  nixosTests,
-  testers,
-}:
-
-buildPythonPackage (finalAttrs: {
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
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools_changelog_shortener",' ""
-  '';
-
-  sourceRoot = "${finalAttrs.src.name}/server";
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    aiohttp
-    appdirs
-    defusedxml
-    devpi-common
-    execnet
-    httpx
-    itsdangerous
-    packaging
-    passlib
-    platformdirs
-    pluggy
-    py
-    pyramid
-    repoze-lru
-    setuptools
-    strictyaml
-    waitress
-  ]
-  ++ passlib.optional-dependencies.argon2;
-
-  nativeCheckInputs = [
-    beautifulsoup4
-    nginx
-    packaging-legacy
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
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe822dfde9a6..df6026177d5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3870,7 +3870,7 @@ self: super: with self; {
 
   devpi-ldap = callPackage ../development/python-modules/devpi-ldap { };
 
-  devpi-server = callPackage ../development/python-modules/devpi-server { };
+  devpi-server = callPackage ../by-name/de/devpi-server/unwrapped.nix { };
 
   devpi-web = callPackage ../development/python-modules/devpi-web { };
 
