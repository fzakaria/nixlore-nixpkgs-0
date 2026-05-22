From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sv-lang: 9.1 -> 11.0; sv-lang_9: init at 9.1
Date: Fri, 22 May 2026 00:37:18 +0000
Message-ID: <522853.patch.4a16f9129a3e@nixpkgs.nixlore.dev>
In-Reply-To: <522853@nixpkgs.nixlore.dev>
References: <522853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522853/commits/4a16f9129a3e2c4595bd9e2e90879e2284878dfe
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Different versions of sv-lang are not compatible, so packages depending
on this package need a specific version. The original sv-lang (v9.1)
becomes sv-lang_9.
---
 pkgs/by-name/ci/circt/package.nix     |  4 +-
 pkgs/by-name/sv/sv-lang/package.nix   | 12 ++---
 pkgs/by-name/sv/sv-lang_9/package.nix | 70 +++++++++++++++++++++++++++
 pkgs/by-name/ve/veridian/package.nix  |  6 +--
 4 files changed, 79 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/sv/sv-lang_9/package.nix

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index f855bf648c17..925a98b3fbf8 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -9,7 +9,7 @@
   ninja,
   lit,
   z3,
-  sv-lang,
+  sv-lang_9, # update sv-lang version here according to upstream requirements
   fmt,
   boost,
   mimalloc,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     fmt
     mimalloc
-    sv-lang
+    sv-lang_9
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 8ab3836fc923..2f49a2bbbead 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -13,21 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sv-lang";
-  version = "9.1";
+  version = "11.0";
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IfRh6F6vA+nFa+diPKD2aMv9kRbvVIY80IqX0d+d5JA=";
+    hash = "sha256-popHzwX0qwv2POAl7/qX3e//OwJRXGtSl9xogpSn2LI=";
   };
 
-  postPatch = ''
-    substituteInPlace external/CMakeLists.txt --replace-fail \
-      'set(mimalloc_min_version "2.2")' \
-      'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'
-  '';
-
   cmakeFlags = [
     # fix for https://github.com/NixOS/nixpkgs/issues/144170
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
@@ -36,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSLANG_INCLUDE_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
   ];
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     python3
diff --git a/pkgs/by-name/sv/sv-lang_9/package.nix b/pkgs/by-name/sv/sv-lang_9/package.nix
new file mode 100644
index 000000000000..00097262e32b
--- /dev/null
+++ b/pkgs/by-name/sv/sv-lang_9/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  catch2_3,
+  cmake,
+  ninja,
+  fmt,
+  mimalloc,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sv-lang";
+  version = "9.1";
+
+  src = fetchFromGitHub {
+    owner = "MikePopoloski";
+    repo = "slang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IfRh6F6vA+nFa+diPKD2aMv9kRbvVIY80IqX0d+d5JA=";
+  };
+
+  postPatch = ''
+    substituteInPlace external/CMakeLists.txt --replace-fail \
+      'set(mimalloc_min_version "2.2")' \
+      'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'
+  '';
+
+  cmakeFlags = [
+    # fix for https://github.com/NixOS/nixpkgs/issues/144170
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+
+    "-DSLANG_INCLUDE_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
+  ];
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    ninja
+  ];
+
+  strictDeps = true;
+
+  buildInputs = [
+    boost
+    fmt
+    mimalloc
+    # though only used in tests, cmake will complain its absence when configuring
+    catch2_3
+  ];
+
+  # TODO: a mysterious linker error occurs when building the unittests on darwin.
+  # The error occurs when using catch2_3 in nixpkgs, not when fetching catch2_3 using CMake
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    description = "SystemVerilog compiler and language services";
+    homepage = "https://github.com/MikePopoloski/slang";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sharzy ];
+    mainProgram = "slang";
+    platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/by-name/ve/veridian/package.nix b/pkgs/by-name/ve/veridian/package.nix
index d487f1923d58..27735dbeaee0 100644
--- a/pkgs/by-name/ve/veridian/package.nix
+++ b/pkgs/by-name/ve/veridian/package.nix
@@ -10,7 +10,7 @@
   boost,
   fmt,
   openssl,
-  sv-lang,
+  sv-lang_9, # update sv-lang version here according to upstream requirements
   mimalloc,
 
   verible,
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage {
     boost
     fmt
     openssl
-    sv-lang
+    sv-lang_9
     mimalloc
   ];
 
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage {
     OPENSSL_NO_VENDOR = "1";
     RUSTFLAGS = "-C link-args=-lmimalloc";
     # this is needed so that veridian doesn't try to build the sv-lang package itself
-    SLANG_INSTALL_PATH = sv-lang;
+    SLANG_INSTALL_PATH = sv-lang_9;
   };
 
   passthru = {
