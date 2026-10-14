From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/82] swiftPackages.swift-lmdb: init at 6.4.0
Date: Wed, 14 Oct 2026 12:58:06 +0000
Message-ID: <574002.patch.8cff2ac94484@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/8cff2ac944848a57c4210d4002867b5356c340ea
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swift-lmdb/files/LMDBConfig.cmake      |  7 ++
 .../swift/by-name/sw/swift-lmdb/package.nix   | 70 +++++++++++++++++++
 pkgs/development/compilers/swift/sources.json |  3 +
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-lmdb/files/LMDBConfig.cmake
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-lmdb/package.nix

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/files/LMDBConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/files/LMDBConfig.cmake
new file mode 100644
index 000000000000..4c149a0c6de8
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/files/LMDBConfig.cmake
@@ -0,0 +1,7 @@
+if (NOT TARGET LMDB::CLMDB)
+    add_library(LMDB::CLMDB @buildType@ IMPORTED)
+    set_target_properties(LMDB::CLMDB PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}CLMDB${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/include"
+    )
+endif ()
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/package.nix
new file mode 100644
index 000000000000..2063f5525e87
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+  ninja,
+  stdenv,
+  swift_sources,
+  swift_release,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-lmdb";
+  version = swift_release;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-lmdb";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.swift-lmdb) hash;
+  };
+
+  strictDeps = true;
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+
+  installPhase =
+    # swift-lmdb does not provide an install target, so do it manually.
+    ''
+      runHook preInstall
+
+      # Install the dylib
+      install -m755 -D -t "''${!outputLib}/lib" \
+        lib/libCLMDB${stdenv.hostPlatform.extensions.library}
+
+      # Install the headers.
+      install -m644 -D -t "''${!outputDev}/include" \
+        ../Sources/CLMDB/include/*
+
+      # Install CMake config file for the Swift-LMDB library.
+      mkdir -p "''${!outputDev}/lib/cmake/LMDB"
+      substitute ${./files/LMDBConfig.cmake} "''${!outputDev}/lib/cmake/LMDB/LMDBConfig.cmake" \
+        --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+        --replace-fail '@dev@' "''${!outputDev}" \
+        --replace-fail '@lib@' "''${!outputLib}"
+
+      runHook postInstall
+    '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/swiftlang/swift-lmdb";
+    description = "SwiftPM wrapper around LMDB";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.openldap;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift/sources.json b/pkgs/development/compilers/swift/sources.json
index 9c48604a0f6a..77a81fd300aa 100644
--- a/pkgs/development/compilers/swift/sources.json
+++ b/pkgs/development/compilers/swift/sources.json
@@ -57,6 +57,9 @@
   "swift-llbuild": {
     "hash": "sha256-w4P8eMRe+9pMuRQURmku7Z6MrPlLSDqMXuvVkUJHfiw="
   },
+  "swift-lmdb": {
+    "hash": "sha256-gTCzlvrrQhTsl9FI04nU9vkv7ZB2kEGz487r+r+0w40="
+  },
   "swift-package-manager": {
     "hash": "sha256-Gu5NFuowFzdZuj/qraR3RjBFCsrvDWjGoiSNYHJTY5g="
   },
