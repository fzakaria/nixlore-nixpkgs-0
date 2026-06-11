From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.selenium-wire-roadtx: init at 0-unstable-2026-05-20
Date: Thu, 11 Jun 2026 14:21:40 +0000
Message-ID: <530745.patch.19d5f3137ee0@nixpkgs.nixlore.dev>
In-Reply-To: <530745@nixpkgs.nixlore.dev>
References: <530745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530745/commits/19d5f3137ee00a060f3e546262555ec5663d166a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extends Selenium's Python bindings to give you the ability to inspect
requests made by the browser

https://github.com/dirkjanm/selenium-wire-roadtx
---
 .../selenium-wire-roadtx/default.nix          | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/python-modules/selenium-wire-roadtx/default.nix

diff --git a/pkgs/development/python-modules/selenium-wire-roadtx/default.nix b/pkgs/development/python-modules/selenium-wire-roadtx/default.nix
new file mode 100644
index 000000000000..f3b333bd7bb7
--- /dev/null
+++ b/pkgs/development/python-modules/selenium-wire-roadtx/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  blinker,
+  brotli,
+  buildPythonPackage,
+  certifi,
+  cryptography,
+  fetchFromGitHub,
+  gunicorn,
+  h2,
+  httpbin,
+  hyperframe,
+  kaitaistruct,
+  nix-update-script,
+  pyasn1,
+  pyopenssl,
+  pyparsing,
+  pysocks,
+  pytestCheckHook,
+  ruamel-yaml,
+  selenium,
+  setuptools,
+  wsproto,
+  zstandard,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "selenium-wire-roadtx";
+  version = "0-unstable-2026-05-20";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dirkjanm";
+    repo = "selenium-wire-roadtx";
+    rev = "98e91ea9e2472902d19b4a328a2ea08539b488b9";
+    hash = "sha256-WhGsgIuJrbc6Emq9B0uin7FUKc/qPH9E1DUjt/FIVZs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    blinker
+    brotli
+    certifi
+    cryptography
+    h2
+    hyperframe
+    kaitaistruct
+    pyasn1
+    pyopenssl
+    pyparsing
+    pysocks
+    ruamel-yaml
+    selenium
+    wsproto
+    zstandard
+  ];
+
+  nativeCheckInputs = [
+    gunicorn
+    httpbin
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "seleniumwire" ];
+
+  disabledTestPaths = [
+    # Don't run End2End tests
+    "tests/end2end/test_end2end.py"
+    # Don't run MitM tests
+    "tests/seleniumwire/test_server.py"
+  ];
+
+  disabledTests = [
+    # Tests require setup
+    "BackendIntegrationTest"
+    # AssertionError
+    "test_save_response"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Extends Selenium's Python bindings to give you the ability to inspect requests made by the browser";
+    homepage = "https://github.com/dirkjanm/selenium-wire-roadtx";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd369638c47a..59128805b25d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17810,6 +17810,8 @@ self: super: with self; {
 
   selenium-wire = callPackage ../development/python-modules/selenium-wire { };
 
+  selenium-wire-roadtx = callPackage ../development/python-modules/selenium-wire-roadtx { };
+
   semantic-version = callPackage ../development/python-modules/semantic-version { };
 
   semaphore-bot = callPackage ../development/python-modules/semaphore-bot { };
