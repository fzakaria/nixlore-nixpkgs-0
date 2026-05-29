From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tlparse: init at 0.4.8
Date: Fri, 29 May 2026 16:14:42 +0000
Message-ID: <525636.patch.2132ac177de5@nixpkgs.nixlore.dev>
In-Reply-To: <525636@nixpkgs.nixlore.dev>
References: <525636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525636/commits/2132ac177de574ddfa1875d0b979814984e636dd
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the `cargo check` test suite as a separate integration test.
---
 .../python-modules/tlparse/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/tlparse/default.nix

diff --git a/pkgs/development/python-modules/tlparse/default.nix b/pkgs/development/python-modules/tlparse/default.nix
new file mode 100644
index 000000000000..ad9dbe6999e4
--- /dev/null
+++ b/pkgs/development/python-modules/tlparse/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tlparse";
+  version = "0.4.8";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "meta-pytorch";
+    repo = "tlparse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qqMhuMM9P32HqPzdTYeRwvmh3zpBOPdxNy/p1RQizVE=";
+  };
+
+  cargoHash = "sha256-q5JaOacChdg57dBL5vQjYd1ht2fBBYnw6+RFIWXYfkY=";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    name = "${finalAttrs.pname}-${finalAttrs.version}";
+    hash = finalAttrs.cargoHash;
+  };
+
+  build-system = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # Run `cargo check` as integration test
+  passthru.tests.integration = rustPlatform.buildRustPackage {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoHash
+      ;
+  };
+
+  meta = {
+    description = "Top-level parser for PyTorch profiler and autograd traces";
+    homepage = "https://github.com/meta-pytorch/tlparse";
+    changelog = "https://github.com/meta-pytorch/tlparse/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jherland ];
+    mainProgram = "tlparse";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56265c592f27..4fbd900780a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20474,6 +20474,8 @@ self: super: with self; {
 
   tlds = callPackage ../development/python-modules/tlds { };
 
+  tlparse = callPackage ../development/python-modules/tlparse { };
+
   tls-client = callPackage ../development/python-modules/tls-client { };
 
   tls-parser = callPackage ../development/python-modules/tls-parser { };
