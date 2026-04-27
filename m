From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] p4c: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:08 +0000
Message-ID: <514031.patch.2ba0b2e17333@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/2ba0b2e17333b5925831f9daa59ee0ba114f1e57
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p4/p4c/package.nix            | 112 +++++++++++++++++++++
 pkgs/development/compilers/p4c/default.nix | 111 --------------------
 pkgs/top-level/all-packages.nix            |   4 -
 3 files changed, 112 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/by-name/p4/p4c/package.nix
 delete mode 100644 pkgs/development/compilers/p4c/default.nix

diff --git a/pkgs/by-name/p4/p4c/package.nix b/pkgs/by-name/p4/p4c/package.nix
new file mode 100644
index 000000000000..b514d899afa2
--- /dev/null
+++ b/pkgs/by-name/p4/p4c/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  boehmgc,
+  bison,
+  flex,
+  protobuf_21,
+  gmp,
+  boost,
+  python3,
+  doxygen,
+  graphviz,
+  libbpf,
+  libllvm,
+  enableDocumentation ? true,
+  enableBPF ? true,
+  enableDPDK ? true,
+  enableBMV2 ? true,
+  enableGraphBackend ? true,
+  enableP4Tests ? true,
+  enableGTests ? true,
+  enableMultithreading ? false,
+}:
+let
+  toCMakeBoolean = v: if v then "ON" else "OFF";
+  protobuf = protobuf_21;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "p4c";
+  version = "1.2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "p4lang";
+    repo = "p4c";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Whdryz1Gt0ymE7cj+mI95lW3Io9yBvLqcWa04gu5zEw=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Fix gcc-13 build:
+    #   https://github.com/p4lang/p4c/pull/4084
+    (fetchpatch {
+      name = "gcc-13.patch";
+      url = "https://github.com/p4lang/p4c/commit/6756816100b7c51e3bf717ec55114a8e8575ba1d.patch";
+      hash = "sha256-wWM1qjgQCNMPdrhQF38jzFgODUsAcaHTajdbV7L3y8o=";
+    })
+  ];
+
+  postFetch = ''
+    rm -rf backends/ebpf/runtime/contrib/libbpf
+    rm -rf control-plane/p4runtime
+  '';
+
+  cmakeFlags = [
+    "-DENABLE_BMV2=${toCMakeBoolean enableBMV2}"
+    "-DENABLE_EBPF=${toCMakeBoolean enableBPF}"
+    "-DENABLE_UBPF=${toCMakeBoolean enableBPF}"
+    "-DENABLE_DPDK=${toCMakeBoolean enableDPDK}"
+    "-DENABLE_P4C_GRAPHS=${toCMakeBoolean enableGraphBackend}"
+    "-DENABLE_P4TEST=${toCMakeBoolean enableP4Tests}"
+    "-DENABLE_DOCS=${toCMakeBoolean enableDocumentation}"
+    "-DENABLE_GC=ON"
+    "-DENABLE_GTESTS=${toCMakeBoolean enableGTests}"
+    "-DENABLE_PROTOBUF_STATIC=OFF" # static protobuf has been removed since 3.21.6
+    "-DENABLE_MULTITHREAD=${toCMakeBoolean enableMultithreading}"
+    "-DENABLE_GMP=ON"
+  ];
+
+  checkTarget = "check";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    bison
+    flex
+    cmake
+    protobuf
+    python3
+  ]
+  ++ lib.optionals enableDocumentation [
+    doxygen
+    graphviz
+  ]
+  ++ lib.optionals enableBPF [
+    libllvm
+    libbpf
+  ];
+
+  buildInputs = [
+    protobuf
+    boost
+    boehmgc
+    gmp
+    flex
+  ];
+
+  meta = {
+    changelog = "https://github.com/p4lang/p4c/releases";
+    description = "Reference compiler for the P4 programming language";
+    homepage = "https://github.com/p4lang/p4c";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      raitobezarius
+      govanify
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/compilers/p4c/default.nix b/pkgs/development/compilers/p4c/default.nix
deleted file mode 100644
index 2bb196df1263..000000000000
--- a/pkgs/development/compilers/p4c/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  boehmgc,
-  bison,
-  flex,
-  protobuf,
-  gmp,
-  boost,
-  python3,
-  doxygen,
-  graphviz,
-  libbpf,
-  libllvm,
-  enableDocumentation ? true,
-  enableBPF ? true,
-  enableDPDK ? true,
-  enableBMV2 ? true,
-  enableGraphBackend ? true,
-  enableP4Tests ? true,
-  enableGTests ? true,
-  enableMultithreading ? false,
-}:
-let
-  toCMakeBoolean = v: if v then "ON" else "OFF";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "p4c";
-  version = "1.2.4.1";
-
-  src = fetchFromGitHub {
-    owner = "p4lang";
-    repo = "p4c";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Whdryz1Gt0ymE7cj+mI95lW3Io9yBvLqcWa04gu5zEw=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Fix gcc-13 build:
-    #   https://github.com/p4lang/p4c/pull/4084
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/p4lang/p4c/commit/6756816100b7c51e3bf717ec55114a8e8575ba1d.patch";
-      hash = "sha256-wWM1qjgQCNMPdrhQF38jzFgODUsAcaHTajdbV7L3y8o=";
-    })
-  ];
-
-  postFetch = ''
-    rm -rf backends/ebpf/runtime/contrib/libbpf
-    rm -rf control-plane/p4runtime
-  '';
-
-  cmakeFlags = [
-    "-DENABLE_BMV2=${toCMakeBoolean enableBMV2}"
-    "-DENABLE_EBPF=${toCMakeBoolean enableBPF}"
-    "-DENABLE_UBPF=${toCMakeBoolean enableBPF}"
-    "-DENABLE_DPDK=${toCMakeBoolean enableDPDK}"
-    "-DENABLE_P4C_GRAPHS=${toCMakeBoolean enableGraphBackend}"
-    "-DENABLE_P4TEST=${toCMakeBoolean enableP4Tests}"
-    "-DENABLE_DOCS=${toCMakeBoolean enableDocumentation}"
-    "-DENABLE_GC=ON"
-    "-DENABLE_GTESTS=${toCMakeBoolean enableGTests}"
-    "-DENABLE_PROTOBUF_STATIC=OFF" # static protobuf has been removed since 3.21.6
-    "-DENABLE_MULTITHREAD=${toCMakeBoolean enableMultithreading}"
-    "-DENABLE_GMP=ON"
-  ];
-
-  checkTarget = "check";
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    bison
-    flex
-    cmake
-    protobuf
-    python3
-  ]
-  ++ lib.optionals enableDocumentation [
-    doxygen
-    graphviz
-  ]
-  ++ lib.optionals enableBPF [
-    libllvm
-    libbpf
-  ];
-
-  buildInputs = [
-    protobuf
-    boost
-    boehmgc
-    gmp
-    flex
-  ];
-
-  meta = {
-    changelog = "https://github.com/p4lang/p4c/releases";
-    description = "Reference compiler for the P4 programming language";
-    homepage = "https://github.com/p4lang/p4c";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      raitobezarius
-      govanify
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83d51e990a04..3b76d55a700b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2917,10 +2917,6 @@ with pkgs;
 
   optifine = optifinePackages.optifine-latest;
 
-  p4c = callPackage ../development/compilers/p4c {
-    protobuf = protobuf_21;
-  };
-
   packagekit = callPackage ../tools/package-management/packagekit { };
 
   pakcs = callPackage ../development/compilers/pakcs { };
