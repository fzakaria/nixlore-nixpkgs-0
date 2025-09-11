From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] catch2_3: move to pkgs/by-name
Date: Thu, 11 Sep 2025 16:38:25 +0000
Message-ID: <442086.patch.e57793dfd2e6@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/e57793dfd2e6767cb59c31a29d2967f47c02b986
X-GitHub-Login: qweered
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
index aadbbeac1b37..bc81bb5cb7c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1894,8 +1894,6 @@ with pkgs;
 
   catch2 = callPackage ../development/libraries/catch2 { };
 
-  catch2_3 = callPackage ../development/libraries/catch2/3.nix { };
-
   ceres-solver = callPackage ../development/libraries/ceres-solver {
     gflags = null; # only required for examples/tests
   };
