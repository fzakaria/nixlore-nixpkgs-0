From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] mongocxx: move to by-name
Date: Thu, 21 Aug 2025 08:34:20 +0000
Message-ID: <435514.patch.c8af5328331d@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/c8af5328331da50c6c4ae09ab0868e535ff5e710
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongocxx/package.nix          | 64 +++++++++++++++++++
 .../libraries/mongocxx/default.nix            | 64 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/mo/mongocxx/package.nix
 delete mode 100644 pkgs/development/libraries/mongocxx/default.nix

diff --git a/pkgs/by-name/mo/mongocxx/package.nix b/pkgs/by-name/mo/mongocxx/package.nix
new file mode 100644
index 000000000000..947da3423261
--- /dev/null
+++ b/pkgs/by-name/mo/mongocxx/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mongoc,
+  openssl,
+  cyrus_sasl,
+  cmake,
+  validatePkgConfig,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mongocxx";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "mongo-cxx-driver";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-fAOOQyXJ6H4Rt8gRGJnvb5I7E505MOAjNDcFqXUdY+U=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/bsoncxx/cmake/libbsoncxx.pc.in \
+      src/mongocxx/cmake/libmongocxx.pc.in \
+      --replace "\''${prefix}/" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    validatePkgConfig
+  ];
+
+  buildInputs = [
+    mongoc
+    openssl
+    cyrus_sasl
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_STANDARD=20"
+    "-DBUILD_VERSION=${finalAttrs.version}"
+    "-DENABLE_UNINSTALL=OFF"
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = with lib; {
+    description = "Official C++ client library for MongoDB";
+    homepage = "http://mongocxx.org";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      adriandole
+      vcele
+    ];
+    pkgConfigModules = [
+      "libmongocxx"
+      "libbsoncxx"
+    ];
+    platforms = platforms.all;
+    badPlatforms = [ "x86_64-darwin" ]; # needs sdk >= 10.14
+  };
+})
diff --git a/pkgs/development/libraries/mongocxx/default.nix b/pkgs/development/libraries/mongocxx/default.nix
deleted file mode 100644
index 947da3423261..000000000000
--- a/pkgs/development/libraries/mongocxx/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  mongoc,
-  openssl,
-  cyrus_sasl,
-  cmake,
-  validatePkgConfig,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mongocxx";
-  version = "4.0.0";
-
-  src = fetchFromGitHub {
-    owner = "mongodb";
-    repo = "mongo-cxx-driver";
-    tag = "r${finalAttrs.version}";
-    hash = "sha256-fAOOQyXJ6H4Rt8gRGJnvb5I7E505MOAjNDcFqXUdY+U=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/bsoncxx/cmake/libbsoncxx.pc.in \
-      src/mongocxx/cmake/libmongocxx.pc.in \
-      --replace "\''${prefix}/" ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    validatePkgConfig
-  ];
-
-  buildInputs = [
-    mongoc
-    openssl
-    cyrus_sasl
-  ];
-
-  cmakeFlags = [
-    "-DCMAKE_CXX_STANDARD=20"
-    "-DBUILD_VERSION=${finalAttrs.version}"
-    "-DENABLE_UNINSTALL=OFF"
-  ];
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = with lib; {
-    description = "Official C++ client library for MongoDB";
-    homepage = "http://mongocxx.org";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      adriandole
-      vcele
-    ];
-    pkgConfigModules = [
-      "libmongocxx"
-      "libbsoncxx"
-    ];
-    platforms = platforms.all;
-    badPlatforms = [ "x86_64-darwin" ]; # needs sdk >= 10.14
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52acd4dfae46..6a8a6d24204b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15444,8 +15444,6 @@ with pkgs;
 
   meilisearch_1_11 = callPackage ../by-name/me/meilisearch/package.nix { version = "1.11.3"; };
 
-  mongocxx = callPackage ../development/libraries/mongocxx/default.nix { };
-
   muse = libsForQt5.callPackage ../applications/audio/muse { };
 
   nixDependencies = recurseIntoAttrs (
