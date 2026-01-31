From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmedge: migrate to by-name
Date: Sat, 31 Jan 2026 20:24:36 +0000
Message-ID: <485719.patch.420bc3e1d4ac@nixpkgs.nixlore.dev>
In-Reply-To: <485719@nixpkgs.nixlore.dev>
References: <485719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485719/commits/420bc3e1d4ac37fa331227e375f62ebe70cdacd5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmedge/package.nix        | 73 +++++++++++++++++++++
 pkgs/development/tools/wasmedge/default.nix | 73 ---------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 73 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/wa/wasmedge/package.nix
 delete mode 100644 pkgs/development/tools/wasmedge/default.nix

diff --git a/pkgs/by-name/wa/wasmedge/package.nix b/pkgs/by-name/wa/wasmedge/package.nix
new file mode 100644
index 000000000000..ef53ac37b52f
--- /dev/null
+++ b/pkgs/by-name/wa/wasmedge/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchFromGitHub,
+  llvmPackages_19,
+  boost,
+  cmake,
+  spdlog,
+  libxml2,
+  libffi,
+  testers,
+}:
+
+let
+  # The supported version is found in the changelog, the documentation does indicate a minimum version but not a maximum.
+  # The project is also using a `flake.nix` so we can retrieve the used llvm version with:
+  #
+  # ```shell
+  # nix eval --inputs-from .# nixpkgs#llvmPackages.libllvm.version
+  # ```
+  #
+  # > Where `.#` is the flake path were the repo `wasmedge` was cloned at the expected version.
+  llvmPackages = llvmPackages_19;
+  stdenv = llvmPackages.stdenv;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wasmedge";
+  version = "0.16.1";
+
+  src = fetchFromGitHub {
+    owner = "WasmEdge";
+    repo = "WasmEdge";
+    rev = finalAttrs.version;
+    sha256 = "sha256-h98gjBITAYpD6pdrlgfOC0cAYdJA6i9fWdD0bMsuEK4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    llvmPackages.lld
+  ];
+
+  buildInputs = [
+    boost
+    spdlog
+    llvmPackages.llvm
+    libxml2
+    libffi
+  ];
+
+  cmakeFlags = [
+    "-DWASMEDGE_BUILD_TESTS=OFF" # Tests are downloaded using git
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DWASMEDGE_FORCE_DISABLE_LTO=ON"
+  ];
+
+  postPatch = ''
+    echo -n $version > VERSION
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    homepage = "https://wasmedge.org/";
+    license = with lib.licenses; [ asl20 ];
+    description = "Lightweight, high-performance, and extensible WebAssembly runtime for cloud native, edge, and decentralized applications";
+    maintainers = with lib.maintainers; [ dit7ya ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
deleted file mode 100644
index bb4077f53b3f..000000000000
--- a/pkgs/development/tools/wasmedge/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  llvmPackages_19,
-  boost,
-  cmake,
-  spdlog,
-  libxml2,
-  libffi,
-  testers,
-}:
-
-let
-  # The supported version is found in the changelog, the documentation does indicate a minimum version but not a maximum.
-  # The project is also using a `flake.nix` so we can retrieve the used llvm version with:
-  #
-  # ```shell
-  # nix eval --inputs-from .# nixpkgs#llvmPackages.libllvm.version
-  # ```
-  #
-  # > Where `.#` is the flake path were the repo `wasmedge` was cloned at the expected version.
-  llvmPackages = llvmPackages_19;
-in
-llvmPackages.stdenv.mkDerivation (finalAttrs: {
-  pname = "wasmedge";
-  version = "0.16.1";
-
-  src = fetchFromGitHub {
-    owner = "WasmEdge";
-    repo = "WasmEdge";
-    rev = finalAttrs.version;
-    sha256 = "sha256-h98gjBITAYpD6pdrlgfOC0cAYdJA6i9fWdD0bMsuEK4=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    llvmPackages.lld
-  ];
-
-  buildInputs = [
-    boost
-    spdlog
-    llvmPackages.llvm
-    libxml2
-    libffi
-  ];
-
-  cmakeFlags = [
-    "-DWASMEDGE_BUILD_TESTS=OFF" # Tests are downloaded using git
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DWASMEDGE_FORCE_DISABLE_LTO=ON"
-  ];
-
-  postPatch = ''
-    echo -n $version > VERSION
-  '';
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
-  };
-
-  meta = {
-    homepage = "https://wasmedge.org/";
-    license = with lib.licenses; [ asl20 ];
-    description = "Lightweight, high-performance, and extensible WebAssembly runtime for cloud native, edge, and decentralized applications";
-    maintainers = with lib.maintainers; [ dit7ya ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66b9024e7295..e4870b02b986 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3665,10 +3665,6 @@ with pkgs;
 
   buildWasmBindgenCli = callPackage ../build-support/wasm-bindgen-cli { };
 
-  wasmedge = callPackage ../development/tools/wasmedge {
-    stdenv = clangStdenv;
-  };
-
   woodpecker-agent = callPackage ../development/tools/continuous-integration/woodpecker/agent.nix { };
 
   woodpecker-cli = callPackage ../development/tools/continuous-integration/woodpecker/cli.nix { };
