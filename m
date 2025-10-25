From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.choreographer: 1.2.1 -> 1.4.0
Date: Sat, 25 Oct 2025 03:18:04 +0000
Message-ID: <455432.patch.a2fd3e183c4d@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432/commits/a2fd3e183c4def3fd76a4d3ba2ccc970a4b75a20
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use cefsimple as the browser, overridable via the browser argument.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/choreographer/default.nix  | 78 +++++++++++++++++--
 .../choreographer/headless-ozone.patch        | 11 +++
 2 files changed, 81 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/choreographer/headless-ozone.patch

diff --git a/pkgs/development/python-modules/choreographer/default.nix b/pkgs/development/python-modules/choreographer/default.nix
index 53ecaaf6fa2d..0a227e544c27 100644
--- a/pkgs/development/python-modules/choreographer/default.nix
+++ b/pkgs/development/python-modules/choreographer/default.nix
@@ -1,52 +1,114 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  makeWrapper,
 
   # build-system
   setuptools,
+  setuptools-git-versioning,
 
   # dependencies
   logistro,
+  platformdirs,
   simplejson,
+
+  # tests
+  async-timeout,
+  numpy,
+  pytest-asyncio,
+  pytestCheckHook,
+
+  browser ? cefsimple,
+  cefsimple,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "choreographer";
-  version = "1.2.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "choreographer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WjAE3UlUCiXK5DxwmZvehQQaoJRkgEE8rNJQdAyOM4Q=";
+    hash = "sha256-CGIH3tkRX9wheZeUXA+eW4yS8Lmee6W/R0pfJySpKHQ=";
   };
 
+  patches = [ ./headless-ozone.patch ];
+
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "setuptools-git-versioning"' "" \
-      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
+    substituteInPlace src/choreographer/browsers/chromium.py \
+      --replace-fail '"""Find a chromium based browser."""' \
+                     '"""Find a chromium based browser."""
+            return os.environ.get("BROWSER_PATH", "${placeholder "out"}/libexec/choreographer/browser")'
   '';
 
+  nativeBuildInputs = [ makeWrapper ];
+
   build-system = [
     setuptools
+    setuptools-git-versioning
   ];
 
   dependencies = [
     logistro
+    platformdirs
     simplejson
   ];
 
+  postInstall = ''
+    makeWrapper ${lib.getExe browser} $out/libexec/choreographer/browser \
+      --add-flags "--url=about:blank"
+  '';
+
+  nativeCheckInputs = [
+    async-timeout
+    numpy
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # No display in the build sandbox, and builders may be slow
+  preCheck = ''
+    substituteInPlace tests/conftest.py \
+      --replace-fail '@pytest.fixture(params=[True, False], ids=["headless", ""])' \
+                     '@pytest.fixture(params=[True], ids=["headless"])' \
+      --replace-fail 'pytest.default_timeout = 24' 'pytest.default_timeout = 120'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Chromium's sandbox can't load the store-symlinked CEF framework; test
+    # only --no-sandbox on macOS (how kaleido drives it anyway).
+    substituteInPlace tests/conftest.py \
+      --replace-fail '@pytest.fixture(params=[True, False], ids=["enable_sandbox", ""])' \
+                     '@pytest.fixture(params=[False], ids=[""])'
+  '';
+
+  disabledTests = [
+    # Assume the browser is found by searching PATH
+    "test_internal"
+    "test_canary"
+    # Require network access
+    "test_create_and_wait"
+    "test_navigate_and_wait"
+  ];
+
   pythonImportsCheck = [ "choreographer" ];
 
-  # Tests require running chrome
-  doCheck = false;
+  # Browser tests can't run in the macOS build sandbox: no headless backend
+  # (no Ozone) and CEF aborts on the sandbox-denied system appearance,
+  # WindowServer and IOKit. Gated so it is only set when those checks run.
+  __noChroot = stdenv.hostPlatform.isDarwin && finalAttrs.doInstallCheck;
+
+  passthru = {
+    inherit browser;
+  };
 
   meta = {
     description = "Devtools Protocol implementation for chrome";
     homepage = "https://github.com/plotly/choreographer";
-    changelog = "https://github.com/plotly/choreographer/blob/${finalAttrs.src.tag}/CHANGELOG.txt";
+    changelog = "https://github.com/plotly/choreographer/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/choreographer/headless-ozone.patch b/pkgs/development/python-modules/choreographer/headless-ozone.patch
new file mode 100644
index 000000000000..c4c95957ff96
--- /dev/null
+++ b/pkgs/development/python-modules/choreographer/headless-ozone.patch
@@ -0,0 +1,11 @@
+--- a/src/choreographer/browsers/chromium.py
++++ b/src/choreographer/browsers/chromium.py
+@@ -255,6 +255,8 @@
+             cli.append("--disable-gpu")
+         if self.headless:
+             cli.append("--headless")
++            if platform.system() == "Linux":
++                cli.append("--ozone-platform=headless")
+         if self.proxy_server:
+             cli.append(f"--proxy-server={self.proxy_server}")
+         if not self.sandbox_enabled:
