From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.togglcli: rename from toggl-cli
Date: Thu, 26 Nov 2026 06:41:18 +0000
Message-ID: <593459.patch.f1b6e19e5fab@nixpkgs.nixlore.dev>
In-Reply-To: <593459@nixpkgs.nixlore.dev>
References: <593459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593459/commits/f1b6e19e5fabb404153895b37706c122f188c726
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 30d0eb3484e89a56b68b9bf67f44828e1a6d89d3)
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
index 431d6e97214c..8545e1a65a7e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -833,6 +833,7 @@ mapAliases {
   threadpool = throw "'threadpool' has been removed, since it is obsolete"; # Added 2026-01-09
   tikteck = throw "'tikteck' has been removed because Home Assistant dropped its integration"; # Added 2026-06-04
   tikzplotlib = throw "tikzplotlib was removed because it is incompatible with recent versions of matplotlib and webcolors"; # added 2025-11-11
+  toggl-cli = togglcli; # added 2026-11-25
   torchtnt-nightly = throw "'torchtnt-nightly' was only needed as a test dependency for 'torcheval', but these tests are no longer run"; # added 2025-11-12
   torchtune = throw "'torchtune' was removed because it is unmaintained upstream."; # added 2026-07-02
   torrent_parser = throw "'torrent_parser' has been renamed to/replaced by 'torrent-parser'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40a3908c1091..bc430f547efa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21235,7 +21235,7 @@ self: super: with self; {
 
   todoist-api-python = callPackage ../development/python-modules/todoist-api-python { };
 
-  toggl-cli = callPackage ../development/python-modules/toggl-cli { };
+  togglcli = callPackage ../development/python-modules/togglcli { };
 
   togrill-bluetooth = callPackage ../development/python-modules/togrill-bluetooth { };
 
