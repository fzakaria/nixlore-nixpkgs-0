From: "Sharlon N. Regales" <sharlonregales@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oxitest: init at 1.0.0
Date: Sun, 28 Jun 2026 20:21:18 +0000
Message-ID: <536432.patch.2ba4e7983332@nixpkgs.nixlore.dev>
In-Reply-To: <536432@nixpkgs.nixlore.dev>
References: <536432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536432/commits/2ba4e79833325eaf61cdf2f4d1faf89857a2c1ac
X-GitHub-Login: snregales
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fast Python test runner written in Rust. Collection, scheduling,
parallelism, caching, and reporting are handled by the Rust core
while fixtures, marks, and assertions stay in pure Python.

https://github.com/kalonji-tools/oxitest

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 maintainers/maintainer-list.nix               |  5 ++
 .../python-modules/oxitest/default.nix        | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/oxitest/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b5e3f4959cf..8cac49fc4a2a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26043,6 +26043,11 @@
     github = "snpschaaf";
     githubId = 105843013;
   };
+  snregales = {
+    github = "snregales";
+    githubId = 31469087;
+    name = "Stephan N. Regales";
+  };
   snu = {
     email = "kabelfrickler@gmail.com";
     github = "snue";
diff --git a/pkgs/development/python-modules/oxitest/default.nix b/pkgs/development/python-modules/oxitest/default.nix
new file mode 100644
index 000000000000..5a6badb81408
--- /dev/null
+++ b/pkgs/development/python-modules/oxitest/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cargo,
+  rustPlatform,
+  rustc,
+  writeText,
+  runCommand,
+}:
+
+let
+  oxitest = buildPythonPackage rec {
+    pname = "oxitest";
+    version = "1.0.0";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "kalonji-tools";
+      repo = "oxitest";
+      tag = "v${version}";
+      hash = "sha256-X4xRXqXXsc8bGydHGk3w2j/klL/TXa7tEKt42kHTQGk=";
+    };
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit pname version src;
+      hash = "sha256-nBEmgsU7WDIsy32UclzwqHz10KAMlQ5htZ3+jgPsUnc=";
+    };
+
+    nativeBuildInputs = [
+      cargo
+      rustPlatform.cargoSetupHook
+      rustPlatform.maturinBuildHook
+      rustc
+    ];
+
+    doCheck = false;
+
+    pythonImportsCheck = [ "oxitest" ];
+
+    passthru.tests = {
+      version = runCommand "${pname}-version-test" { } ''
+        ${lib.getExe oxitest} --version | grep -q "${version}"
+        touch $out
+      '';
+      smoke = runCommand "${pname}-smoke-test" { } ''
+        ${lib.getExe oxitest} ${writeText "test_smoke.py" ''
+          def test_smoke():
+              assert 1 + 1 == 2, "basic arithmetic should work"
+        ''}
+        touch $out
+      '';
+    };
+
+    meta = {
+      description = "A fast Python test runner written in Rust";
+      homepage = "https://github.com/kalonji-tools/oxitest";
+      changelog = "https://github.com/kalonji-tools/oxitest/blob/v${version}/CHANGELOG.md";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ snregales ];
+      mainProgram = "oxitest";
+    };
+  };
+in
+oxitest
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03d1906efcd4..06ba8d1cc839 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12364,6 +12364,8 @@ self: super: with self; {
 
   owslib = callPackage ../development/python-modules/owslib { };
 
+  oxitest = callPackage ../development/python-modules/oxitest { };
+
   oyaml = callPackage ../development/python-modules/oyaml { };
 
   p1monitor = callPackage ../development/python-modules/p1monitor { };
