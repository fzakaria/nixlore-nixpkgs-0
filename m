From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] flatbuffers{,_23}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:37 +0000
Message-ID: <479415.patch.f9033e7ae0d8@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/f9033e7ae0d8592730953ee84cc6af0b5b519794
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/fl/flatbuffers/package.nix       | 47 +++++++++++++++++++
 pkgs/by-name/fl/flatbuffers_23/package.nix    | 47 +++++++++++++++++++
 pkgs/development/libraries/flatbuffers/23.nix | 47 -------------------
 .../libraries/flatbuffers/default.nix         | 47 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 94 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/fl/flatbuffers/package.nix
 create mode 100644 pkgs/by-name/fl/flatbuffers_23/package.nix
 delete mode 100644 pkgs/development/libraries/flatbuffers/23.nix
 delete mode 100644 pkgs/development/libraries/flatbuffers/default.nix

diff --git a/pkgs/by-name/fl/flatbuffers/package.nix b/pkgs/by-name/fl/flatbuffers/package.nix
new file mode 100644
index 000000000000..c9309930da81
--- /dev/null
+++ b/pkgs/by-name/fl/flatbuffers/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flatbuffers";
+  version = "25.9.23";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "flatbuffers";
+    rev = "v${version}";
+    hash = "sha256-A9nWfgcuVW3x9MDFeviCUK/oGcWJQwadI8LqNR8BlQw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  cmakeFlags = [
+    "-DFLATBUFFERS_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DFLATBUFFERS_OSX_BUILD_UNIVERSAL=OFF"
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkTarget = "test";
+
+  meta = {
+    description = "Memory Efficient Serialization Library";
+    longDescription = ''
+      FlatBuffers is an efficient cross platform serialization library for
+      games and other memory constrained apps. It allows you to directly
+      access serialized data without unpacking/parsing it first, while still
+      having great forwards/backwards compatibility.
+    '';
+    homepage = "https://google.github.io/flatbuffers/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.teh ];
+    mainProgram = "flatc";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/fl/flatbuffers_23/package.nix b/pkgs/by-name/fl/flatbuffers_23/package.nix
new file mode 100644
index 000000000000..3befe98ae47e
--- /dev/null
+++ b/pkgs/by-name/fl/flatbuffers_23/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flatbuffers";
+  version = "23.5.26";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "flatbuffers";
+    rev = "v${version}";
+    hash = "sha256-e+dNPNbCHYDXUS/W+hMqf/37fhVgEGzId6rhP3cToTE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  cmakeFlags = [
+    "-DFLATBUFFERS_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DFLATBUFFERS_OSX_BUILD_UNIVERSAL=OFF"
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkTarget = "test";
+
+  meta = {
+    description = "Memory Efficient Serialization Library";
+    longDescription = ''
+      FlatBuffers is an efficient cross platform serialization library for
+      games and other memory constrained apps. It allows you to directly
+      access serialized data without unpacking/parsing it first, while still
+      having great forwards/backwards compatibility.
+    '';
+    homepage = "https://google.github.io/flatbuffers/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.teh ];
+    mainProgram = "flatc";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/flatbuffers/23.nix b/pkgs/development/libraries/flatbuffers/23.nix
deleted file mode 100644
index 3befe98ae47e..000000000000
--- a/pkgs/development/libraries/flatbuffers/23.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "flatbuffers";
-  version = "23.5.26";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "flatbuffers";
-    rev = "v${version}";
-    hash = "sha256-e+dNPNbCHYDXUS/W+hMqf/37fhVgEGzId6rhP3cToTE=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    python3
-  ];
-
-  cmakeFlags = [
-    "-DFLATBUFFERS_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
-    "-DFLATBUFFERS_OSX_BUILD_UNIVERSAL=OFF"
-  ];
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  checkTarget = "test";
-
-  meta = {
-    description = "Memory Efficient Serialization Library";
-    longDescription = ''
-      FlatBuffers is an efficient cross platform serialization library for
-      games and other memory constrained apps. It allows you to directly
-      access serialized data without unpacking/parsing it first, while still
-      having great forwards/backwards compatibility.
-    '';
-    homepage = "https://google.github.io/flatbuffers/";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.teh ];
-    mainProgram = "flatc";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/flatbuffers/default.nix b/pkgs/development/libraries/flatbuffers/default.nix
deleted file mode 100644
index c9309930da81..000000000000
--- a/pkgs/development/libraries/flatbuffers/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "flatbuffers";
-  version = "25.9.23";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "flatbuffers";
-    rev = "v${version}";
-    hash = "sha256-A9nWfgcuVW3x9MDFeviCUK/oGcWJQwadI8LqNR8BlQw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    python3
-  ];
-
-  cmakeFlags = [
-    "-DFLATBUFFERS_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
-    "-DFLATBUFFERS_OSX_BUILD_UNIVERSAL=OFF"
-  ];
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  checkTarget = "test";
-
-  meta = {
-    description = "Memory Efficient Serialization Library";
-    longDescription = ''
-      FlatBuffers is an efficient cross platform serialization library for
-      games and other memory constrained apps. It allows you to directly
-      access serialized data without unpacking/parsing it first, while still
-      having great forwards/backwards compatibility.
-    '';
-    homepage = "https://google.github.io/flatbuffers/";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.teh ];
-    mainProgram = "flatc";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aca1dd68fcb6..e10513c9f168 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7930,9 +7930,6 @@ with pkgs;
     protobuf_21
     ;
 
-  flatbuffers = callPackage ../development/libraries/flatbuffers { };
-  flatbuffers_23 = callPackage ../development/libraries/flatbuffers/23.nix { };
-
   nanopbMalloc = callPackage ../by-name/na/nanopb/package.nix { enableMalloc = true; };
 
   pth = if stdenv.hostPlatform.isMusl then npth else gnupth;
