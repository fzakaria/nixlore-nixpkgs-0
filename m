From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Fri, 12 Dec 2025 03:42:01 +0000
Message-ID: <470049.patch.b28b11433f39@nixpkgs.nixlore.dev>
In-Reply-To: <470049@nixpkgs.nixlore.dev>
References: <470049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470049/commits/b28b11433f3937cc192b91ce5286b8387509b8ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad6e7926d1ca6e23f03a80cf1a91ba9b42c0d75c)
---
 doc/release-notes/rl-2511.section.md          |   2 +
 .../python-modules/bugwarrior/default.nix     | 134 ++++++++++++------
 2 files changed, 94 insertions(+), 42 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 82ec0a2a4991..baa6daea1584 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -178,6 +178,8 @@
 
 - `orjail` package has been removed as it is broken by the latest firejail release and seems unmaintained.
 
+- `python3Packages.bugwarrior` has been updated to major version 2.0.0 which will likely require manual intervention. See [release notes](https://github.com/GothenburgBitFactory/bugwarrior/releases/tag/2.0.0).
+
 - `pcp` has been removed because the upstream repo was archived and it hasn't been updated since 2021.
 
 - `podofo` has been updated from `0.9.8` to `1.0.0`. These releases are by nature very incompatible due to major API changes. The legacy versions can be found under `podofo_0_10` and `podofo_0_9`.
diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index 52049e3e619a..93ad071decff 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -1,68 +1,118 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
+  fetchFromGitHub,
+  taskwarrior3,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
   setuptools,
-  twiggy,
-  requests,
-  offtrac,
-  python-bugzilla,
-  taskw,
-  python-dateutil,
-  pytz,
-  keyring,
-  six,
-  jinja2,
-  pycurl,
+  click,
   dogpile-cache,
+  importlib-metadata,
+  jinja2,
   lockfile,
-  click,
-  pyxdg,
-  future,
+  pydantic,
+  python-dateutil,
+  pytz,
+  requests,
+  taskw,
+  debianbts,
+  python-bugzilla,
+  google-api-python-client,
+  google-auth-oauthlib,
   jira,
+  keyring,
+  offtrac,
+  pytestCheckHook,
+  docutils,
+  pytest-subtests,
+  responses,
+  sphinx,
+  sphinx-click,
+  sphinx-inline-tabs,
 }:
 
 buildPythonPackage rec {
   pname = "bugwarrior";
-  version = "1.8.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
+  version = "2.0.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f024c29d2089b826f05481cace33a62aa984f33e98d226f6e41897e6f11b3f51";
+  src = fetchFromGitHub {
+    owner = "GothenburgBitFactory";
+    repo = "bugwarrior";
+    tag = version;
+    hash = "sha256-VuHTrkxLZmQOxyig2krVU9UZDDbLY08MfB9si08lh3E=";
   };
 
-  propagatedBuildInputs = [
-    setuptools
-    twiggy
-    requests
-    offtrac
-    python-bugzilla
-    taskw
-    python-dateutil
-    pytz
-    keyring
-    six
-    jinja2
-    pycurl
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
     dogpile-cache
+    importlib-metadata
+    jinja2
     lockfile
-    click
-    pyxdg
-    future
-    jira
+    pydantic
+    python-dateutil
+    pytz
+    requests
+    taskw
+  ]
+  ++ pydantic.optional-dependencies.email;
+  pythonRemoveDeps = [ "tomli" ];
+
+  optional-dependencies = {
+    bts = [ debianbts ];
+    bugzilla = [ python-bugzilla ];
+    gmail = [
+      google-api-python-client
+      google-auth-oauthlib
+    ];
+    jira = [ jira ];
+    keyring = [ keyring ];
+    trac = [ offtrac ];
+  };
+
+  nativeCheckInputs = [
+    taskwarrior3
+    versionCheckHook
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    docutils
+    pytest-subtests
+    responses
+    sphinx
+    sphinx-click
+    sphinx-inline-tabs
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
+  disabledTestPaths = [
+    # Optional dependencies for these services aren't packaged.
+    "tests/test_kanboard.py"
+    "tests/test_phab.py"
+    "tests/test_todoist.py"
+  ];
+  disabledTests = [
+    # Requires ini2toml dependency, which isn't packaged.
+    "TestIni2Toml"
+    # Import services for which the optional dependencies aren't packaged.
+    "TestValidation"
+    "ExampleTest"
+    "TestServices"
   ];
 
-  # for the moment oauth2client <4.0.0 and megaplan>=1.4 are missing for running the test suite.
-  doCheck = false;
+  pythonImportsCheck = [ "bugwarrior" ];
 
   meta = {
     homepage = "https://github.com/GothenburgBitFactory/bugwarrior";
     description = "Sync github, bitbucket, bugzilla, and trac issues with taskwarrior";
+    changelog = "https://github.com/GothenburgBitFactory/bugwarrior/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ pierron ];
+    mainProgram = "bugwarrior";
+    maintainers = with lib.maintainers; [
+      pierron
+      ryneeverett
+    ];
   };
 }
