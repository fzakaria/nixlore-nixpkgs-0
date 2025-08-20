From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] catch2_3: move to pkgs/by-name
Date: Wed, 20 Aug 2025 19:25:10 +0000
Message-ID: <435366.patch.acb05054f64d@nixpkgs.nixlore.dev>
In-Reply-To: <435366@nixpkgs.nixlore.dev>
References: <435366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435366/commits/acb05054f64df107cf18e07b6846473253f6bf70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catch2_3/package.nix    | 66 +++++++++++++++++++++++++
 pkgs/development/libraries/catch2/3.nix | 66 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/ca/catch2_3/package.nix
 delete mode 100644 pkgs/development/libraries/catch2/3.nix

diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
new file mode 100644
index 000000000000..7bc475e22559
--- /dev/null
+++ b/pkgs/by-name/ca/catch2_3/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "catch2";
+  version = "3.9.1";
+
+  src = fetchFromGitHub {
+    owner = "catchorg";
+    repo = "Catch2";
+    tag = "v${version}";
+    hash = "sha256-mkNdjbnSf8bprZ9QMYTlfMM4KBPH0v7njWzqUF/jk84=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMake/*.pc.in \
+      --replace-fail "\''${prefix}/" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  hardeningDisable = [ "trivialautovarinit" ];
+
+  cmakeFlags = [
+    "-DCATCH_DEVELOPMENT_BUILD=ON"
+    "-DCATCH_BUILD_TESTING=${if doCheck then "ON" else "OFF"}"
+    "-DCATCH_ENABLE_WERROR=OFF"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && doCheck) [
+    # test has a faulty path normalization technique that won't work in
+    # our darwin build environment https://github.com/catchorg/Catch2/issues/1691
+    "-DCMAKE_CTEST_ARGUMENTS=-E;ApprovalTests"
+  ];
+
+  env =
+    lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
+      # Tests fail on x86_32 if compiled with x87 floats: https://github.com/catchorg/Catch2/issues/2796
+      NIX_CFLAGS_COMPILE = "-msse2 -mfpmath=sse";
+    }
+    // lib.optionalAttrs (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) {
+      # Build failure caused by -Werror: https://github.com/catchorg/Catch2/issues/2808
+      NIX_CFLAGS_COMPILE = "-Wno-error=cast-align";
+    };
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    python3
+  ];
+
+  meta = {
+    description = "Modern, C++-native, test framework for unit-tests";
+    homepage = "https://github.com/catchorg/Catch2";
+    changelog = "https://github.com/catchorg/Catch2/blob/${src.tag}/docs/release-notes.md";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ dotlambda ];
+    platforms = with lib.platforms; unix ++ windows;
+  };
+}
diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
deleted file mode 100644
index 7bc475e22559..000000000000
--- a/pkgs/development/libraries/catch2/3.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "catch2";
-  version = "3.9.1";
-
-  src = fetchFromGitHub {
-    owner = "catchorg";
-    repo = "Catch2";
-    tag = "v${version}";
-    hash = "sha256-mkNdjbnSf8bprZ9QMYTlfMM4KBPH0v7njWzqUF/jk84=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMake/*.pc.in \
-      --replace-fail "\''${prefix}/" ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  hardeningDisable = [ "trivialautovarinit" ];
-
-  cmakeFlags = [
-    "-DCATCH_DEVELOPMENT_BUILD=ON"
-    "-DCATCH_BUILD_TESTING=${if doCheck then "ON" else "OFF"}"
-    "-DCATCH_ENABLE_WERROR=OFF"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && doCheck) [
-    # test has a faulty path normalization technique that won't work in
-    # our darwin build environment https://github.com/catchorg/Catch2/issues/1691
-    "-DCMAKE_CTEST_ARGUMENTS=-E;ApprovalTests"
-  ];
-
-  env =
-    lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
-      # Tests fail on x86_32 if compiled with x87 floats: https://github.com/catchorg/Catch2/issues/2796
-      NIX_CFLAGS_COMPILE = "-msse2 -mfpmath=sse";
-    }
-    // lib.optionalAttrs (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) {
-      # Build failure caused by -Werror: https://github.com/catchorg/Catch2/issues/2808
-      NIX_CFLAGS_COMPILE = "-Wno-error=cast-align";
-    };
-
-  doCheck = true;
-
-  nativeCheckInputs = [
-    python3
-  ];
-
-  meta = {
-    description = "Modern, C++-native, test framework for unit-tests";
-    homepage = "https://github.com/catchorg/Catch2";
-    changelog = "https://github.com/catchorg/Catch2/blob/${src.tag}/docs/release-notes.md";
-    license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    platforms = with lib.platforms; unix ++ windows;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0f5f04f3b41..5c50fe64341f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1903,8 +1903,6 @@ with pkgs;
 
   catch2 = callPackage ../development/libraries/catch2 { };
 
-  catch2_3 = callPackage ../development/libraries/catch2/3.nix { };
-
   ceres-solver = callPackage ../development/libraries/ceres-solver {
     gflags = null; # only required for examples/tests
   };
