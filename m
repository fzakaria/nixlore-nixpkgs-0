From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] wasmer: move to by-name
Date: Thu, 21 Aug 2025 08:34:11 +0000
Message-ID: <435514.patch.21b40568f1e3@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/21b40568f1e32448d0989d287ffee28066670306
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmer/package.nix            | 76 +++++++++++++++++++
 .../interpreters/wasmer/default.nix           | 76 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 76 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/wa/wasmer/package.nix
 delete mode 100644 pkgs/development/interpreters/wasmer/default.nix

diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
new file mode 100644
index 000000000000..da8a9fe6ce71
--- /dev/null
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  llvmPackages_18,
+  libffi,
+  libxml2,
+  withLLVM ? true,
+  withSinglepass ? true,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wasmer";
+  version = "5.0.4";
+
+  src = fetchFromGitHub {
+    owner = "wasmerio";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-rP0qvSb9PxsTMAq0hpB+zdSTHvridyCVdukLUYxdao8=";
+  };
+
+  cargoHash = "sha256-Fympp2A04viibo4U79FiBSJIeGDUWS34OOwebCks6S0=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = lib.optionals withLLVM [
+    llvmPackages_18.llvm
+    libffi
+    libxml2
+  ];
+
+  # check references to `compiler_features` in Makefile on update
+  buildFeatures = [
+    "cranelift"
+    "wasmer-artifact-create"
+    "static-artifact-create"
+    "wasmer-artifact-load"
+    "static-artifact-load"
+  ]
+  ++ lib.optional withLLVM "llvm"
+  ++ lib.optional withSinglepass "singlepass";
+
+  cargoBuildFlags = [
+    "--manifest-path"
+    "lib/cli/Cargo.toml"
+    "--bin"
+    "wasmer"
+  ];
+
+  env.LLVM_SYS_180_PREFIX = lib.optionalString withLLVM llvmPackages_18.llvm.dev;
+
+  # Tests are failing due to `Cannot allocate memory` and other reasons
+  doCheck = false;
+
+  meta = {
+    description = "Universal WebAssembly Runtime";
+    mainProgram = "wasmer";
+    longDescription = ''
+      Wasmer is a standalone WebAssembly runtime for running WebAssembly outside
+      of the browser, supporting WASI and Emscripten. Wasmer can be used
+      standalone (via the CLI) and embedded in different languages, running in
+      x86 and ARM devices.
+    '';
+    homepage = "https://wasmer.io/";
+    license = lib.licenses.mit;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [
+      Br1ght0ne
+      shamilton
+      nickcao
+    ];
+  };
+}
diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
deleted file mode 100644
index 7415fa2e2003..000000000000
--- a/pkgs/development/interpreters/wasmer/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  llvmPackages,
-  libffi,
-  libxml2,
-  withLLVM ? true,
-  withSinglepass ? true,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wasmer";
-  version = "5.0.4";
-
-  src = fetchFromGitHub {
-    owner = "wasmerio";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-rP0qvSb9PxsTMAq0hpB+zdSTHvridyCVdukLUYxdao8=";
-  };
-
-  cargoHash = "sha256-Fympp2A04viibo4U79FiBSJIeGDUWS34OOwebCks6S0=";
-
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = lib.optionals withLLVM [
-    llvmPackages.llvm
-    libffi
-    libxml2
-  ];
-
-  # check references to `compiler_features` in Makefile on update
-  buildFeatures = [
-    "cranelift"
-    "wasmer-artifact-create"
-    "static-artifact-create"
-    "wasmer-artifact-load"
-    "static-artifact-load"
-  ]
-  ++ lib.optional withLLVM "llvm"
-  ++ lib.optional withSinglepass "singlepass";
-
-  cargoBuildFlags = [
-    "--manifest-path"
-    "lib/cli/Cargo.toml"
-    "--bin"
-    "wasmer"
-  ];
-
-  env.LLVM_SYS_180_PREFIX = lib.optionalString withLLVM llvmPackages.llvm.dev;
-
-  # Tests are failing due to `Cannot allocate memory` and other reasons
-  doCheck = false;
-
-  meta = {
-    description = "Universal WebAssembly Runtime";
-    mainProgram = "wasmer";
-    longDescription = ''
-      Wasmer is a standalone WebAssembly runtime for running WebAssembly outside
-      of the browser, supporting WASI and Emscripten. Wasmer can be used
-      standalone (via the CLI) and embedded in different languages, running in
-      x86 and ARM devices.
-    '';
-    homepage = "https://wasmer.io/";
-    license = lib.licenses.mit;
-    platforms = with lib.platforms; linux ++ darwin;
-    maintainers = with lib.maintainers; [
-      Br1ght0ne
-      shamilton
-      nickcao
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 629cd6b8794b..043fdf15e6d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15769,10 +15769,6 @@ with pkgs;
 
   wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
 
-  wasmer = callPackage ../development/interpreters/wasmer {
-    llvmPackages = llvmPackages_18;
-  };
-
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
   winePackagesFor =
