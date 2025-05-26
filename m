From: "archer-65" <mario.liguori.056@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongoc_2: init at 2.5.0
Date: Mon, 26 May 2025 19:46:13 +0000
Message-ID: <411219.patch.f735a604b440@nixpkgs.nixlore.dev>
In-Reply-To: <411219@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219/commits/f735a604b44022ad3a99959f6242830509c2514d
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongoc/generic.nix   | 70 ++++++++++++++++++++++++++++
 pkgs/by-name/mo/mongoc/package.nix   | 64 ++-----------------------
 pkgs/by-name/mo/mongoc_2/package.nix |  6 +++
 3 files changed, 81 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/mo/mongoc/generic.nix
 create mode 100644 pkgs/by-name/mo/mongoc_2/package.nix

diff --git a/pkgs/by-name/mo/mongoc/generic.nix b/pkgs/by-name/mo/mongoc/generic.nix
new file mode 100644
index 000000000000..9c7d4f926309
--- /dev/null
+++ b/pkgs/by-name/mo/mongoc/generic.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  zlib,
+  zstd,
+  icu,
+  cyrus_sasl,
+  snappy,
+  nix-update-script,
+  version,
+  hash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mongoc";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "mongo-c-driver";
+    tag = finalAttrs.version;
+    inherit hash;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+    zstd
+    icu
+    cyrus_sasl
+    snappy
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_VERSION=${finalAttrs.version}"
+    "-DENABLE_UNINSTALL=OFF"
+    "-DENABLE_AUTOMATIC_INIT_AND_CLEANUP=OFF"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  # remove forbidden reference to $TMPDIR
+  preFixup = ''
+    rm -rf src/{libmongoc,libbson}
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Official C client library for MongoDB";
+    homepage = "http://mongoc.org";
+    license = lib.licenses.asl20;
+    mainProgram = "mongoc-stat";
+    maintainers = with lib.maintainers; [ archer-65 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/mo/mongoc/package.nix b/pkgs/by-name/mo/mongoc/package.nix
index b6be37873fcb..1442e509c6aa 100644
--- a/pkgs/by-name/mo/mongoc/package.nix
+++ b/pkgs/by-name/mo/mongoc/package.nix
@@ -1,60 +1,6 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  openssl,
-  zlib,
-  zstd,
-  icu,
-  cyrus_sasl,
-  snappy,
-}:
+{ callPackage }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mongoc";
-  version = "1.30.3";
-
-  src = fetchFromGitHub {
-    owner = "mongodb";
-    repo = "mongo-c-driver";
-    tag = finalAttrs.version;
-    hash = "sha256-3mzqsrbXfrtAAC5igIna5dAgU8FH23lkMS2IacVlCmI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-    zlib
-    zstd
-    icu
-    cyrus_sasl
-    snappy
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_VERSION=${finalAttrs.version}"
-    "-DENABLE_UNINSTALL=OFF"
-    "-DENABLE_AUTOMATIC_INIT_AND_CLEANUP=OFF"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
-
-  # remove forbidden reference to $TMPDIR
-  preFixup = ''
-    rm -rf src/{libmongoc,libbson}
-  '';
-
-  meta = {
-    description = "Official C client library for MongoDB";
-    homepage = "http://mongoc.org";
-    license = lib.licenses.asl20;
-    mainProgram = "mongoc-stat";
-    maintainers = with lib.maintainers; [ archer-65 ];
-    platforms = lib.platforms.all;
-  };
-})
+callPackage ./generic.nix {
+  version = "1.30.8";
+  hash = "sha256-gdng/aVri59LkHTX+CZqSa9rQ/29EAai3DPXsWm+4HM=";
+}
diff --git a/pkgs/by-name/mo/mongoc_2/package.nix b/pkgs/by-name/mo/mongoc_2/package.nix
new file mode 100644
index 000000000000..094200cda0fa
--- /dev/null
+++ b/pkgs/by-name/mo/mongoc_2/package.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+callPackage ../mongoc/generic.nix {
+  version = "2.5.0";
+  hash = "sha256-8qNur9r7YAz4Ejs0fvoIIpAbB7ofjzz/Te8alnm9PWs=";
+}
