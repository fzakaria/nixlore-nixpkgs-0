From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/57] python3Packages.serialx: init at 0.6.0
Date: Wed, 07 Jan 2026 18:10:27 +0000
Message-ID: <477824.patch.20a709667fba@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/20a709667fba9f1888014c89cf0d108998d9073b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.serialx: init at 0.6.11
---
 .../python-modules/serialx/default.nix        | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/serialx/default.nix

diff --git a/pkgs/development/python-modules/serialx/default.nix b/pkgs/development/python-modules/serialx/default.nix
new file mode 100644
index 000000000000..a338ecf3ae0e
--- /dev/null
+++ b/pkgs/development/python-modules/serialx/default.nix
@@ -0,0 +1,67 @@
+{
+  buildPythonPackage,
+  cargo,
+  fetchFromGitHub,
+  lib,
+  pytest-asyncio,
+  pytest-xdist,
+  pytestCheckHook,
+  rustPlatform,
+  rustc,
+  setuptools,
+  setuptools-rust,
+  setuptools-scm,
+  socat,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "serialx";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "puddly";
+    repo = "serialx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hko0xVpqcmu7NhsS3MZRjfCY21E0g7qUDqAf5bqfw2I=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-mI/6Buuk0VMofcD2LmE3+FpZhISAMzSYxe2IDC2iyAE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-rust
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "serialx" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-xdist
+    pytestCheckHook
+    socat
+  ];
+
+  meta = {
+    changelog = "https://github.com/puddly/serialx/releases/tag/${finalAttrs.src.tag}";
+    description = "Serial library with native async support for Windows and POSIX";
+    homepage = "https://github.com/puddly/serialx";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14db6d1d9a1b..fc35832f36f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17098,6 +17098,8 @@ self: super: with self; {
 
   serializable = callPackage ../development/python-modules/serializable { };
 
+  serialx = callPackage ../development/python-modules/serialx { };
+
   serpent = callPackage ../development/python-modules/serpent { };
 
   serpy = callPackage ../development/python-modules/serpy { };
