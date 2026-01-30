From: "Steve Roques" <steve.roques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turingdb: init at 1.20 - Package TuringDB v1.20 using stdenv.mkDerivation with cmake - Add build dependencies: cmake, pkg-config, git, bison, flex - Add runtime dependencies: curl, openssl, boost, openblas, aws-sdk-cpp, faiss, zlib - Set HEAD_COMMIT_TIMESTAMP via NIX_CFLAGS_COMPILE for reproducible builds - Configure Release build type via cmakeFlags - Add preConfigure check for submodule initialization - Disable tests due to network/external dependency requirements in sandbox - Set proper meta information with BSL-1.1 license and mainProgram - Add roquess at maintainer
Date: Fri, 30 Jan 2026 17:43:31 +0000
Message-ID: <485413.patch.ce1c1c229835@nixpkgs.nixlore.dev>
In-Reply-To: <485413@nixpkgs.nixlore.dev>
References: <485413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485413/commits/ce1c1c22983530e6f40ec2382ddc820de4494128
X-GitHub-Login: roquess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/turing-db/turingdb/releases/tag/v1.20
---
 maintainers/maintainer-list.nix      |  6 ++
 pkgs/by-name/tu/turingdb/package.nix | 86 ++++++++++++++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/tu/turingdb/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9308ac73275..35b7d4a23a8c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22792,6 +22792,12 @@
     githubId = 55679162;
     keys = [ { fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236"; } ];
   };
+  roquess = {
+    name = "Roques Steve";
+    email = "steve.roques@gmail.com";
+    github = "roquess";
+    githubId = 8398054;
+  };
   rorosen = {
     email = "robert.rose@mailbox.org";
     github = "rorosen";
diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
new file mode 100644
index 000000000000..dfcb299c18f2
--- /dev/null
+++ b/pkgs/by-name/tu/turingdb/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  git,
+  bison,
+  flex,
+  curl,
+  openssl,
+  boost,
+  openblas,
+  aws-sdk-cpp,
+  faiss,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "turingdb";
+  version = "1.20";
+
+  src = fetchFromGitHub {
+    owner = "turing-db";
+    repo = "turingdb";
+    rev = "v1.20";
+    hash = "sha256-Izm5Gv7xoPKqCi+4mIfTwmhQGXWeA1dG0hci7iJDEto=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    git
+    bison
+    flex
+  ];
+
+  buildInputs = [
+    curl
+    openssl
+    boost
+    openblas
+    aws-sdk-cpp
+    faiss
+    zlib
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-DHEAD_COMMIT_TIMESTAMP=${toString builtins.currentTime}";
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  preConfigure = ''
+    if [ ! -d "common/.git" ]; then
+      echo "Warning: Submodules might not be properly initialized"
+    fi
+  '';
+
+  # Tests are disabled because they require network access and external dependencies
+  # that are not available in the Nix build sandbox
+  doCheck = false;
+
+  meta = with lib; {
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
+    platforms = lib.platforms.linux;
+    mainProgram = "turingdb";
+    maintainers = with maintainers; [ roquess ];
+  };
+})
