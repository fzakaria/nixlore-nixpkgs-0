From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.patchright: fix build by correcting pyproject.toml
Date: Tue, 28 Jul 2026 19:46:12 +0000
Message-ID: <546804.patch.8599eac855a2@nixpkgs.nixlore.dev>
In-Reply-To: <546804@nixpkgs.nixlore.dev>
References: <546804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546804/commits/8599eac855a2ee8fb69494e75c54c2e6475a3554
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/issues/119
---
 .../python-modules/patchright/default.nix     | 12 +--
 .../match-pyproject-to-package.patch          | 88 +++++++++++++++++++
 2 files changed, 94 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/patchright/match-pyproject-to-package.patch

diff --git a/pkgs/development/python-modules/patchright/default.nix b/pkgs/development/python-modules/patchright/default.nix
index f36176539867..51583461d8f4 100644
--- a/pkgs/development/python-modules/patchright/default.nix
+++ b/pkgs/development/python-modules/patchright/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "patchright";
-  version = "1.58.0";
+  version = "1.61.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,15 +18,15 @@ buildPythonPackage (finalAttrs: {
     owner = "Kaliiiiiiiiii-Vinyzu";
     repo = "patchright-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-msV0CbVbTDSAB1BgxkUOpuzQDr8vMK2/wxJy1SSUU80=";
+    hash = "sha256-2CiN1yxX0Bn+codnzb5DOVR4Dq4ZCICiUItXJjSP4n0=";
   };
 
+  # https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/pull/120
+  patches = [ ./match-pyproject-to-package.patch ];
+
   build-system = [ setuptools ];
 
-  dependencies = [
-    playwright
-    toml
-  ];
+  # No external dependencies.
 
   # Module has no tests
   doCheck = false;
diff --git a/pkgs/development/python-modules/patchright/match-pyproject-to-package.patch b/pkgs/development/python-modules/patchright/match-pyproject-to-package.patch
new file mode 100644
index 000000000000..741a2a167bf7
--- /dev/null
+++ b/pkgs/development/python-modules/patchright/match-pyproject-to-package.patch
@@ -0,0 +1,88 @@
+diff --git a/examples/pyproject.toml b/examples/pyproject.toml
+new file mode 100644
+index 0000000..8da1024
+--- /dev/null
++++ b/examples/pyproject.toml
+@@ -0,0 +1,35 @@
++# Only for test Runs, does not relate to actual Patchright package
++[project]
++name = "patchright-tests"
++version = "1.0.0"
++requires-python = ">=3.11"
++dependencies = [
++    "patchright>=1.59.1",
++]
++
++[tool.pytest.ini_options]
++addopts = "-Wall -rsx" #  -s
++markers = [
++    "skip_browser",
++    "only_browser",
++    "skip_platform",
++    "only_platform"
++]
++junit_family = "xunit2"
++asyncio_mode = "auto"
++asyncio_default_fixture_loop_scope = "session"
++asyncio_default_test_loop_scope = "session"
++
++[dependency-groups]
++dev = [
++    "autobahn>=25.12.2",
++    "pillow>=12.0.0",
++    "pixelmatch>=0.3.0",
++    "pyopenssl>=25.3.0",
++    "pytest>=9.0.2",
++    "pytest-asyncio>=1.3.0",
++    "pytest-timeout>=2.4.0",
++    "requests>=2.32.5",
++    "twisted>=25.5.0",
++    "toml>=0.10.0"
++]
+diff --git a/pyproject.toml b/pyproject.toml
+index 8da1024..ccddf76 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,35 +1,8 @@
+-# Only for test Runs, does not relate to actual Patchright package
+-[project]
+-name = "patchright-tests"
+-version = "1.0.0"
+-requires-python = ">=3.11"
+-dependencies = [
+-    "patchright>=1.59.1",
+-]
+-
+-[tool.pytest.ini_options]
+-addopts = "-Wall -rsx" #  -s
+-markers = [
+-    "skip_browser",
+-    "only_browser",
+-    "skip_platform",
+-    "only_platform"
+-]
+-junit_family = "xunit2"
+-asyncio_mode = "auto"
+-asyncio_default_fixture_loop_scope = "session"
+-asyncio_default_test_loop_scope = "session"
++[build-system]
++requires = ["setuptools>=61.0"]
++build-backend = "setuptools.build_meta"
+ 
+-[dependency-groups]
+-dev = [
+-    "autobahn>=25.12.2",
+-    "pillow>=12.0.0",
+-    "pixelmatch>=0.3.0",
+-    "pyopenssl>=25.3.0",
+-    "pytest>=9.0.2",
+-    "pytest-asyncio>=1.3.0",
+-    "pytest-timeout>=2.4.0",
+-    "requests>=2.32.5",
+-    "twisted>=25.5.0",
+-    "toml>=0.10.0"
+-]
++[project]
++name = "patchright"
++version = "1.61.0"
++description = "A patched drop-in replacement for Playwright"
