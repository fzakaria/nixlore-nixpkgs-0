From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] cassandra-cpp-driver: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:26 +0000
Message-ID: <479415.patch.87e1503fc950@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/87e1503fc9509e0199b570d1e6695a1520457890
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../ca/cassandra-cpp-driver/package.nix       | 64 +++++++++++++++++++
 .../cassandra-cpp-driver/default.nix          | 64 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/ca/cassandra-cpp-driver/package.nix
 delete mode 100644 pkgs/development/libraries/cassandra-cpp-driver/default.nix

diff --git a/pkgs/by-name/ca/cassandra-cpp-driver/package.nix b/pkgs/by-name/ca/cassandra-cpp-driver/package.nix
new file mode 100644
index 000000000000..66e868fe9692
--- /dev/null
+++ b/pkgs/by-name/ca/cassandra-cpp-driver/package.nix
@@ -0,0 +1,64 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  cmake,
+  zlib,
+  libuv,
+  openssl,
+  pkg-config,
+  examples ? false,
+}:
+stdenv.mkDerivation rec {
+  pname = "cassandra-cpp-driver";
+  version = "2.17.1";
+
+  src = fetchFromGitHub {
+    owner = "datastax";
+    repo = "cpp-driver";
+    tag = version;
+    sha256 = "sha256-GuvmKHJknudyn7ahrn/8+kKUA4NW5UjCfkYoX3aTE+Q=";
+  };
+
+  patches = [
+    # https://github.com/apache/cassandra-cpp-driver/pull/580
+    (fetchpatch {
+      name = "fix-cmake-version.patch";
+      url = "https://github.com/apache/cassandra-cpp-driver/commit/a4061051bcdfa0a67117b546897552c38493d545.patch?full_index=1";
+      hash = "sha256-hQhm2SYLd8uPC85/iOH3sEM2KvoIGwV+9NGIJFnZJhc=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    zlib
+    libuv
+    openssl.dev
+  ];
+
+  cmakeFlags =
+    (lib.attrsets.mapAttrsToList
+      (name: value: "-DCASS_BUILD_${name}:BOOL=${if value then "ON" else "OFF"}")
+      {
+        EXAMPLES = examples;
+      }
+    )
+    ++ [ "-DLIBUV_INCLUDE_DIR=${lib.getDev libuv}/include" ];
+
+  meta = {
+    description = "DataStax CPP cassandra driver";
+    longDescription = ''
+      A modern, feature-rich and highly tunable C/C++ client
+      library for Apache Cassandra 2.1+ using exclusively Cassandra’s
+      binary protocol and Cassandra Query Language v3.
+    '';
+    license = with lib.licenses; [ asl20 ];
+    platforms = lib.platforms.x86_64;
+    homepage = "https://docs.datastax.com/en/developer/cpp-driver/";
+    maintainers = [ lib.maintainers.npatsakula ];
+  };
+}
diff --git a/pkgs/development/libraries/cassandra-cpp-driver/default.nix b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
deleted file mode 100644
index 66e868fe9692..000000000000
--- a/pkgs/development/libraries/cassandra-cpp-driver/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  fetchFromGitHub,
-  fetchpatch,
-  lib,
-  stdenv,
-  cmake,
-  zlib,
-  libuv,
-  openssl,
-  pkg-config,
-  examples ? false,
-}:
-stdenv.mkDerivation rec {
-  pname = "cassandra-cpp-driver";
-  version = "2.17.1";
-
-  src = fetchFromGitHub {
-    owner = "datastax";
-    repo = "cpp-driver";
-    tag = version;
-    sha256 = "sha256-GuvmKHJknudyn7ahrn/8+kKUA4NW5UjCfkYoX3aTE+Q=";
-  };
-
-  patches = [
-    # https://github.com/apache/cassandra-cpp-driver/pull/580
-    (fetchpatch {
-      name = "fix-cmake-version.patch";
-      url = "https://github.com/apache/cassandra-cpp-driver/commit/a4061051bcdfa0a67117b546897552c38493d545.patch?full_index=1";
-      hash = "sha256-hQhm2SYLd8uPC85/iOH3sEM2KvoIGwV+9NGIJFnZJhc=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    zlib
-    libuv
-    openssl.dev
-  ];
-
-  cmakeFlags =
-    (lib.attrsets.mapAttrsToList
-      (name: value: "-DCASS_BUILD_${name}:BOOL=${if value then "ON" else "OFF"}")
-      {
-        EXAMPLES = examples;
-      }
-    )
-    ++ [ "-DLIBUV_INCLUDE_DIR=${lib.getDev libuv}/include" ];
-
-  meta = {
-    description = "DataStax CPP cassandra driver";
-    longDescription = ''
-      A modern, feature-rich and highly tunable C/C++ client
-      library for Apache Cassandra 2.1+ using exclusively Cassandra’s
-      binary protocol and Cassandra Query Language v3.
-    '';
-    license = with lib.licenses; [ asl20 ];
-    platforms = lib.platforms.x86_64;
-    homepage = "https://docs.datastax.com/en/developer/cpp-driver/";
-    maintainers = [ lib.maintainers.npatsakula ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14054db131b2..c2227666ee75 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8793,8 +8793,6 @@ with pkgs;
   };
   cassandra = cassandra_4;
 
-  cassandra-cpp-driver = callPackage ../development/libraries/cassandra-cpp-driver/default.nix { };
-
   apache-jena = callPackage ../servers/nosql/apache-jena/binary.nix {
     java = jre;
   };
