From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] aiospamc: init at 0.8.0
Date: Sat, 02 May 2026 16:41:30 +0000
Message-ID: <515907.patch.6851c104c646@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/6851c104c6462451cb0cf73ba270d08a0a6885e7
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
Assisted-by: Codex (gpt-6-luna)
---
 .../python-modules/aiospamc/default.nix       | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiospamc/default.nix

diff --git a/pkgs/development/python-modules/aiospamc/default.nix b/pkgs/development/python-modules/aiospamc/default.nix
new file mode 100644
index 000000000000..0ab359e665f4
--- /dev/null
+++ b/pkgs/development/python-modules/aiospamc/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  certifi,
+  loguru,
+  typer,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-mock,
+  mock,
+  trustme,
+  poetry-core,
+  pythonRelaxDepsHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiospamc";
+  version = "1.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  pythonRelaxDeps = [
+    "typer"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "mjcaley";
+    repo = "aiospamc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9Y0XR37UOpTSbp34rOhb0b3997BnH8OvSXaCc25nW/E=";
+  };
+
+  build-system = [
+    uv-build
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.7.19,<0.8.0' 'uv_build>=0.7.19'
+  '';
+  dependencies = [
+    certifi
+    loguru
+    typer
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-mock
+    mock
+    trustme
+  ];
+
+  pythonImportsCheck = [ "aiospamc" ];
+
+  disabledTestPaths = [
+    "tests/test_cli.py"
+  ];
+
+  meta = {
+    description = "Asyncio-based library to communicate with SpamAssassin's SPAMD service";
+    longDescription = ''
+      Python asyncio-based library that implements the SPAMC/SPAMD client protocol used by SpamAssassin.
+      It allows you to ping, check, and report messages to a SpamAssassin server asynchronously.
+    '';
+    homepage = "https://github.com/mjcaley/aiospamc";
+    changelog = "https://github.com/mjcaley/aiospamc/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccf618720422..60535a2f47e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -558,6 +558,7 @@ self: super: with self; {
 
   aiosmtpd = callPackage ../development/python-modules/aiosmtpd { };
 
+  aiospamc = callPackage ../development/python-modules/aiospamc { };
   aiosmtplib = callPackage ../development/python-modules/aiosmtplib { };
 
   aiosolaredge = callPackage ../development/python-modules/aiosolaredge { };
