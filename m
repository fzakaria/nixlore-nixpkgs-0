From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.solders: init at 0.27.1
Date: Wed, 15 Apr 2026 07:51:29 +0000
Message-ID: <510213.patch.a080aa5e3f55@nixpkgs.nixlore.dev>
In-Reply-To: <510213@nixpkgs.nixlore.dev>
References: <510213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510213/commits/a080aa5e3f5522a312f21bb54b6ab231f1a32575
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python toolkit for Solana

https://github.com/kevinheavey/solders
---
 .../python-modules/solders/default.nix        | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/solders/default.nix

diff --git a/pkgs/development/python-modules/solders/default.nix b/pkgs/development/python-modules/solders/default.nix
new file mode 100644
index 000000000000..ec0e8d023f4c
--- /dev/null
+++ b/pkgs/development/python-modules/solders/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  cargo,
+  pkgs,
+  fetchFromGitHub,
+  jsonalias,
+  openssl,
+  pkg-config,
+  rustc,
+  rustPlatform,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "solders";
+  version = "0.27.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kevinheavey";
+    repo = "solders";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a3G3mMJvnO24w6WEJnEkYUNinXWHR26KupIlq5eik8A=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-+8iaA1Cs+7qiDfQpwPAWSZ1HuF85WaDZB3MN57QOodI=";
+  };
+
+  pythonRelaxDeps = [ "jsonalias" ];
+
+  build-system = [
+    cargo
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  buildInputs = [
+    openssl
+    pkgs.zstd
+  ];
+
+  dependencies = [
+    jsonalias
+    typing-extensions
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+    PKG_CONFIG_PATH = lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
+      openssl
+      pkgs.zstd
+    ];
+  };
+
+  pythonImportsCheck = [ "solders" ];
+
+  meta = {
+    description = "Python toolkit for Solana";
+    homepage = "https://github.com/kevinheavey/solders";
+    changelog = "https://github.com/kevinheavey/solders/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b706727aafe6..f8bd6bc284fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18066,6 +18066,8 @@ self: super: with self; {
 
   solc-select = callPackage ../development/python-modules/solc-select { };
 
+  solders = callPackage ../development/python-modules/solders { };
+
   solidpython2 = callPackage ../development/python-modules/solidpython2 { };
 
   solo-python = callPackage ../development/python-modules/solo-python { };
