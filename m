From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turingdb: init at 1.22
Date: Fri, 30 Jan 2026 15:26:21 +0000
Message-ID: <485369.patch.161fd2981ceb@nixpkgs.nixlore.dev>
In-Reply-To: <485369@nixpkgs.nixlore.dev>
References: <485369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485369/commits/161fd2981ceb474d09a2ba0eeb9668f76642216f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turingdb/package.nix | 110 +++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/tu/turingdb/package.nix

diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
new file mode 100644
index 000000000000..fdbfaae12729
--- /dev/null
+++ b/pkgs/by-name/tu/turingdb/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gitMinimal,
+  bison,
+  flex,
+  curl,
+  nlohmann_json,
+  openssl,
+  boost,
+  openblas,
+  aws-sdk-cpp,
+  faiss,
+  zlib,
+  llvmPackages_20,
+}:
+
+# TuringDB requires LLVM 20 if on aarch Darwin
+let
+  turingstdenv = if stdenv.isDarwin then llvmPackages_20.stdenv else stdenv;
+in
+turingstdenv.mkDerivation (finalAttrs: {
+  pname = "turingdb";
+  version = "1.22";
+
+  src = fetchFromGitHub {
+    owner = "turing-db";
+    repo = "turingdb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gG3KzEC90nLbIisBt4xnHXtz6LesqJxaviIkTrcTMG0=";
+    fetchSubmodules = true;
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $out log -1 --format=%ct > $out/HEAD_COMMIT_TIMESTAMP
+      rm -rf $out/.git
+    '';
+  };
+
+  postPatch = ''
+    substituteInPlace storage/dump/DumpConfig.h \
+      --replace-fail HEAD_COMMIT_TIMESTAMP "$(cat $src/HEAD_COMMIT_TIMESTAMP)"
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    flex
+    gitMinimal
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-sdk-cpp
+    boost
+    curl
+    faiss
+    nlohmann_json
+    openblas
+    openssl
+    zlib
+  ]
+  ++ lib.optionals turingstdenv.isDarwin [ llvmPackages_20.openmp ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "NIX_BUILD" true) # CMake flag for top-level turingdb CMakeLists
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-fopenmp")
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    (lib.cmakeFeature "OpenMP_CXX_FLAGS" "-fopenmp")
+    (lib.cmakeFeature "OpenMP_CXX_LIB_NAMES" "omp")
+    (lib.cmakeFeature "OpenMP_omp_LIBRARY" "${lib.getLib llvmPackages_20.openmp}/lib/libomp.dylib")
+  ];
+
+  # Tests are disabled because they require network access and external dependencies
+  # that are not available in the Nix build sandbox
+  doCheck = false;
+
+  meta = {
+    description = "High performance in-memory column-oriented graph database engine";
+    longDescription = ''
+      TuringDB is a high-performance in-memory column-oriented graph database engine
+      designed for analytical and read-intensive workloads. Built from scratch in C++,
+      it delivers millisecond query latency on graphs with millions of nodes and edges.
+
+      Key features:
+      - 0.1-50ms query latency for analytical queries on 10M+ node graphs
+      - Zero-lock concurrency model
+      - Git-like versioning system for graphs
+      - OpenCypher query language support
+      - Python SDK with comprehensive API
+    '';
+    homepage = "https://turingdb.ai";
+    changelog = "https://github.com/turing-db/turingdb/releases";
+    license = lib.licenses.bsl11;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "turingdb";
+    maintainers = with lib.maintainers; [
+      drupol
+    ];
+  };
+})
