From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] capstone{,4}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:25 +0000
Message-ID: <479415.patch.f5b210085692@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/f5b2100856920d73e490be012615c35ed848fdc4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ca/capstone/package.nix          | 45 ++++++++++++++++
 pkgs/by-name/ca/capstone_4/package.nix        | 51 +++++++++++++++++++
 pkgs/development/libraries/capstone/4.nix     | 51 -------------------
 .../libraries/capstone/default.nix            | 45 ----------------
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 96 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/ca/capstone/package.nix
 create mode 100644 pkgs/by-name/ca/capstone_4/package.nix
 delete mode 100644 pkgs/development/libraries/capstone/4.nix
 delete mode 100644 pkgs/development/libraries/capstone/default.nix

diff --git a/pkgs/by-name/ca/capstone/package.nix b/pkgs/by-name/ca/capstone/package.nix
new file mode 100644
index 000000000000..5fd139afecce
--- /dev/null
+++ b/pkgs/by-name/ca/capstone/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "capstone";
+  version = "5.0.6";
+
+  src = fetchFromGitHub {
+    owner = "capstone-engine";
+    repo = "capstone";
+    rev = version;
+    hash = "sha256-ovIvsxVq+/q5UUMzP4WpxzaE0898uayNc1g2Coignnc=";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ (lib.cmakeBool "CAPSTONE_BUILD_MACOS_THIN" true) ];
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Advanced disassembly library";
+    homepage = "http://www.capstone-engine.org";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      ris
+    ];
+    mainProgram = "cstool";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ca/capstone_4/package.nix b/pkgs/by-name/ca/capstone_4/package.nix
new file mode 100644
index 000000000000..adb245c9b40e
--- /dev/null
+++ b/pkgs/by-name/ca/capstone_4/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "capstone";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "capstone-engine";
+    repo = "capstone";
+    rev = version;
+    sha256 = "sha256-XMwQ7UaPC8YYu4yxsE4bbR3leYPfBHu5iixSLz05r3g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  doCheck = true;
+
+  # CMake 2.6 is deprecated and is no longer supported by CMake > 4
+  # https://github.com/NixOS/nixpkgs/issues/445447
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.6)"  \
+      "cmake_minimum_required(VERSION 3.10)" \
+    --replace-fail \
+      "cmake_policy (SET CMP0048 OLD)" \
+      "cmake_policy (SET CMP0048 NEW)"
+  '';
+
+  meta = {
+    description = "Advanced disassembly library";
+    homepage = "http://www.capstone-engine.org";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      ris
+    ];
+    mainProgram = "cstool";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/capstone/4.nix b/pkgs/development/libraries/capstone/4.nix
deleted file mode 100644
index adb245c9b40e..000000000000
--- a/pkgs/development/libraries/capstone/4.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  fixDarwinDylibNames,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "capstone";
-  version = "4.0.2";
-
-  src = fetchFromGitHub {
-    owner = "capstone-engine";
-    repo = "capstone";
-    rev = version;
-    sha256 = "sha256-XMwQ7UaPC8YYu4yxsE4bbR3leYPfBHu5iixSLz05r3g=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    fixDarwinDylibNames
-  ];
-
-  doCheck = true;
-
-  # CMake 2.6 is deprecated and is no longer supported by CMake > 4
-  # https://github.com/NixOS/nixpkgs/issues/445447
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 2.6)"  \
-      "cmake_minimum_required(VERSION 3.10)" \
-    --replace-fail \
-      "cmake_policy (SET CMP0048 OLD)" \
-      "cmake_policy (SET CMP0048 NEW)"
-  '';
-
-  meta = {
-    description = "Advanced disassembly library";
-    homepage = "http://www.capstone-engine.org";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      ris
-    ];
-    mainProgram = "cstool";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
deleted file mode 100644
index 5fd139afecce..000000000000
--- a/pkgs/development/libraries/capstone/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  fixDarwinDylibNames,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "capstone";
-  version = "5.0.6";
-
-  src = fetchFromGitHub {
-    owner = "capstone-engine";
-    repo = "capstone";
-    rev = version;
-    hash = "sha256-ovIvsxVq+/q5UUMzP4WpxzaE0898uayNc1g2Coignnc=";
-  };
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ (lib.cmakeBool "CAPSTONE_BUILD_MACOS_THIN" true) ];
-
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    fixDarwinDylibNames
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Advanced disassembly library";
-    homepage = "http://www.capstone-engine.org";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      ris
-    ];
-    mainProgram = "cstool";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ec6d5412716..14054db131b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1717,9 +1717,6 @@ with pkgs;
       '';
     });
 
-  capstone = callPackage ../development/libraries/capstone { };
-  capstone_4 = callPackage ../development/libraries/capstone/4.nix { };
-
   ceres-solver = callPackage ../development/libraries/ceres-solver {
     gflags = null; # only required for examples/tests
   };
