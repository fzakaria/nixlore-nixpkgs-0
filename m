From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.toggl-cli: rename to togglcli
Date: Sun, 15 Nov 2026 21:37:55 +0000
Message-ID: <588765.patch.419d42c21c5e@nixpkgs.nixlore.dev>
In-Reply-To: <588765@nixpkgs.nixlore.dev>
References: <588765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588765/commits/419d42c21c5ec7f3cccfde85f0a56654d29ff7fc
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/toggl-cli/default.nix      | 97 -------------------
 .../python-modules/togglcli/default.nix       | 97 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 99 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/development/python-modules/toggl-cli/default.nix
 create mode 100644 pkgs/development/python-modules/togglcli/default.nix

diff --git a/pkgs/development/python-modules/toggl-cli/default.nix b/pkgs/development/python-modules/toggl-cli/default.nix
deleted file mode 100644
index 0d2c114d7895..000000000000
--- a/pkgs/development/python-modules/toggl-cli/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  pbr,
-  setuptools,
-  twine,
-
-  # dependencies
-  click,
-  click-completion,
-  inquirer,
-  notify-py,
-  pendulum,
-  prettytable,
-  requests,
-  validate-email,
-
-  # tests
-  factory-boy,
-  pytest-cov-stub,
-  pytest-mock,
-  pytestCheckHook,
-  versionCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "toggl-cli";
-  version = "4.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "AuHau";
-    repo = "toggl-cli";
-    tag = "v${version}";
-    hash = "sha256-f3s0XlhQZH9xC5xyM+e2VG9j1GK0qqWFm4Xy08Iwj/Q=";
-  };
-
-  env.PBR_VERSION = version;
-
-  build-system = [
-    pbr
-    setuptools
-    twine
-  ];
-
-  pythonRelaxDeps = true;
-
-  dependencies = [
-    click
-    click-completion
-    inquirer
-    notify-py
-    pbr
-    pendulum
-    prettytable
-    requests
-    setuptools
-    validate-email
-  ];
-
-  nativeCheckInputs = [
-    factory-boy
-    pytest-cov-stub
-    pytest-mock
-    pytestCheckHook
-    versionCheckHook
-  ];
-  versionCheckProgram = "${placeholder "out"}/bin/toggl";
-
-  disabledTests = [
-    "integration"
-    "premium"
-    "test_now"
-    "test_parsing"
-    "test_type_check"
-  ];
-
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # PermissionError: [Errno 1] Operation not permitted: '/etc/localtime'
-    "tests/unit/cli/test_types.py"
-  ];
-
-  pythonImportsCheck = [ "toggl" ];
-
-  meta = {
-    description = "Command line tool and set of Python wrapper classes for interacting with toggl's API";
-    homepage = "https://toggl.uhlir.dev/";
-    changelog = "https://github.com/AuHau/toggl-cli/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mmahut ];
-    mainProgram = "toggl";
-  };
-}
diff --git a/pkgs/development/python-modules/togglcli/default.nix b/pkgs/development/python-modules/togglcli/default.nix
new file mode 100644
index 000000000000..f42e14ecfc44
--- /dev/null
+++ b/pkgs/development/python-modules/togglcli/default.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  pbr,
+  setuptools,
+  twine,
+
+  # dependencies
+  click,
+  click-completion,
+  inquirer,
+  notify-py,
+  pendulum,
+  prettytable,
+  requests,
+  validate-email,
+
+  # tests
+  factory-boy,
+  pytest-cov-stub,
+  pytest-mock,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "togglcli";
+  version = "4.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AuHau";
+    repo = "toggl-cli";
+    tag = "v${version}";
+    hash = "sha256-f3s0XlhQZH9xC5xyM+e2VG9j1GK0qqWFm4Xy08Iwj/Q=";
+  };
+
+  env.PBR_VERSION = version;
+
+  build-system = [
+    pbr
+    setuptools
+    twine
+  ];
+
+  pythonRelaxDeps = true;
+
+  dependencies = [
+    click
+    click-completion
+    inquirer
+    notify-py
+    pbr
+    pendulum
+    prettytable
+    requests
+    setuptools
+    validate-email
+  ];
+
+  nativeCheckInputs = [
+    factory-boy
+    pytest-cov-stub
+    pytest-mock
+    pytestCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/toggl";
+
+  disabledTests = [
+    "integration"
+    "premium"
+    "test_now"
+    "test_parsing"
+    "test_type_check"
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # PermissionError: [Errno 1] Operation not permitted: '/etc/localtime'
+    "tests/unit/cli/test_types.py"
+  ];
+
+  pythonImportsCheck = [ "toggl" ];
+
+  meta = {
+    description = "Command line tool and set of Python wrapper classes for interacting with toggl's API";
+    homepage = "https://toggl.uhlir.dev/";
+    changelog = "https://github.com/AuHau/toggl-cli/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mmahut ];
+    mainProgram = "toggl";
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8e8b8b273e24..daacacb60f41 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -823,6 +823,7 @@ mapAliases {
   threadpool = throw "'threadpool' has been removed, since it is obsolete"; # Added 2026-01-09
   tikteck = throw "'tikteck' has been removed because Home Assistant dropped its integration"; # Added 2026-06-04
   tikzplotlib = throw "tikzplotlib was removed because it is incompatible with recent versions of matplotlib and webcolors"; # added 2025-11-11
+  toggl-cli = warnAlias "'toggl-cli' has been renamed to 'togglcli'" togglcli; # Added 2026-11-15
   torchtnt-nightly = throw "'torchtnt-nightly' was only needed as a test dependency for 'torcheval', but these tests are no longer run"; # added 2025-11-12
   torchtune = throw "'torchtune' was removed because it is unmaintained upstream."; # added 2026-07-02
   torrent_parser = throw "'torrent_parser' has been renamed to/replaced by 'torrent-parser'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf76aa3e0f89..4f1a77057ce4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21128,7 +21128,7 @@ self: super: with self; {
 
   todoist-api-python = callPackage ../development/python-modules/todoist-api-python { };
 
-  toggl-cli = callPackage ../development/python-modules/toggl-cli { };
+  togglcli = callPackage ../development/python-modules/togglcli { };
 
   togrill-bluetooth = callPackage ../development/python-modules/togrill-bluetooth { };
 
