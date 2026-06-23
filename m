From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] complexipy: init at 5.6.1
Date: Tue, 23 Jun 2026 17:20:56 +0000
Message-ID: <534673.patch.9392f894ee8f@nixpkgs.nixlore.dev>
In-Reply-To: <534673@nixpkgs.nixlore.dev>
References: <534673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534673/commits/9392f894ee8fb7f94a92166931112b68ea538a17
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency of anki 26.05, so we need to package this to update
that.
---
 pkgs/by-name/co/complexipy/package.nix        |  3 +
 .../python-modules/complexipy/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/co/complexipy/package.nix
 create mode 100644 pkgs/development/python-modules/complexipy/default.nix

diff --git a/pkgs/by-name/co/complexipy/package.nix b/pkgs/by-name/co/complexipy/package.nix
new file mode 100644
index 000000000000..4c02d436ad4c
--- /dev/null
+++ b/pkgs/by-name/co/complexipy/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.complexipy
diff --git a/pkgs/development/python-modules/complexipy/default.nix b/pkgs/development/python-modules/complexipy/default.nix
new file mode 100644
index 000000000000..767cf4d7fcec
--- /dev/null
+++ b/pkgs/development/python-modules/complexipy/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+  tomli,
+  typer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "complexipy";
+  version = "5.6.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rohaquinlop";
+    repo = "complexipy";
+    tag = finalAttrs.version;
+    hash = "sha256-YfLkKJghUEm0RmJihxOYg+pbhU65irb27kkUVCszhRQ=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-bSJCH41jJTxRhCsth1CzJ4dR2O7uLkoIuU+IkxknNjY=";
+  };
+
+  build-system = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = [
+    tomli
+    typer
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -r complexipy
+  '';
+
+  pythonImportsCheck = [ "complexipy" ];
+
+  meta = {
+    description = "Fast Python cognitive complexity analyzer written in Rust";
+    mainProgram = "complexipy";
+    homepage = "https://rohaquinlop.github.io/complexipy/";
+    changelog = "https://github.com/rohaquinlop/complexipy/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euank ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f24b0a29d716..aa39bc099b4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3112,6 +3112,8 @@ self: super: with self; {
 
   compit-inext-api = callPackage ../development/python-modules/compit-inext-api { };
 
+  complexipy = callPackage ../development/python-modules/complexipy { };
+
   compliance-trestle = callPackage ../development/python-modules/compliance-trestle { };
 
   complycube = callPackage ../development/python-modules/complycube { };
