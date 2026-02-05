From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] unicorn-angr: remove
Date: Thu, 05 Feb 2026 16:45:06 +0000
Message-ID: <487341.patch.9341a2193dd4@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341/commits/9341a2193dd472d72819a3b576325547dd23dde7
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicorn-angr/package.nix      | 51 ----------------
 .../python-modules/unicorn-angr/default.nix   | 59 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 --
 5 files changed, 2 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/by-name/un/unicorn-angr/package.nix
 delete mode 100644 pkgs/development/python-modules/unicorn-angr/default.nix

diff --git a/pkgs/by-name/un/unicorn-angr/package.nix b/pkgs/by-name/un/unicorn-angr/package.nix
deleted file mode 100644
index 061b9120ec04..000000000000
--- a/pkgs/by-name/un/unicorn-angr/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "unicorn-angr";
-  # Version must follow what angr requires
-  version = "2.0.1.post1";
-
-  src = fetchFromGitHub {
-    owner = "unicorn-engine";
-    repo = "unicorn";
-    tag = finalAttrs.version;
-    hash = "sha256-Jz5C35rwnDz0CXcfcvWjkwScGNQO1uijF7JrtZhM7mI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isRiscV {
-    # Ensure the linker is using atomic when compiling for RISC-V, otherwise fails
-    NIX_LDFLAGS = "-latomic";
-  };
-
-  cmakeFlags = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    # Some x86 tests are interrupted by signal 10
-    "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;test_x86"
-  ];
-
-  doCheck = true;
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  meta = {
-    description = "Lightweight multi-platform CPU emulator library";
-    homepage = "https://www.unicorn-engine.org";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ fab ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/development/python-modules/unicorn-angr/default.nix b/pkgs/development/python-modules/unicorn-angr/default.nix
deleted file mode 100644
index 92e5c9382009..000000000000
--- a/pkgs/development/python-modules/unicorn-angr/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  distutils,
-  setuptools,
-  unicorn-angr,
-}:
-
-buildPythonPackage rec {
-  pname = "unicorn-angr";
-  version = lib.getVersion unicorn-angr;
-  pyproject = true;
-
-  src = unicorn-angr.src;
-
-  sourceRoot = "${src.name}/bindings/python";
-
-  prePatch = ''
-    ln -s ${unicorn-angr}/lib/libunicorn.* prebuilt/
-  '';
-
-  # Needed on non-x86 linux
-  setupPyBuildFlags =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      "--plat-name"
-      "linux"
-    ]
-    # aarch64 only available from MacOS SDK 11 onwards, so fix the version tag.
-    # otherwise, bdist_wheel may detect "macosx_10_6_arm64" which doesn't make sense.
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      "--plat-name"
-      "macosx_11_0"
-    ];
-
-  build-system = [
-    distutils
-    setuptools
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    mv unicorn unicorn.hidden
-    patchShebangs sample_*.py shellcode.py
-    sh -e sample_all.sh
-
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [ "unicorn" ];
-
-  meta = {
-    description = "Python bindings for Unicorn CPU emulator engine";
-    homepage = "https://www.unicorn-engine.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bd6faeb5bae2..31680933cf18 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2077,6 +2077,7 @@ mapAliases {
   udisks2 = udisks; # Added 2025-10-30
   ue4demos = throw "'ue4demos' has been removed because it is unmaintained"; # Added 2026-02-07
   unicap = throw "'unicap' has been removed because it is unmaintained"; # Added 2025-05-17
+  unicorn-angr = throw "'unicorn-angr' has been removed as angr now uses upstream unicorn"; # Added 2026-02-04
   unifi-poller = throw "'unifi-poller' has been renamed to/replaced by 'unpoller'"; # Converted to throw 2025-10-27
   unixODBC = warnAlias "'unixODBC' has been renamed to 'unixodbc'" unixodbc; # Added 2026-02-12
   unixODBCDrivers = warnAlias "'unixODBCDrivers' has been renamed to 'unixodbcDrivers'" unixodbcDrivers; # Added 2026-02-12
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 65758a2d5391..ab1aada943de 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -608,6 +608,7 @@ mapAliases {
   uamqp = throw "'uamqp' has been removed because it is broken and unmaintained."; # added 2025-06-11
   ufoLib2 = throw "'ufoLib2' has been renamed to/replaced by 'ufolib2'"; # Converted to throw 2025-10-29
   unicode-slugify = throw "'unicode-slugify' has been removed becaues it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
+  unicorn-angr = throw "'unicorn-angr' has been removed as angr now uses upstream unicorn"; # Added 2026-02-04
   unifi = throw "'unifi' has been removed as upstream was archived in 2017"; # Added 2025-08-25
   update_checker = throw "'update_checker' has been renamed to/replaced by 'update-checker'"; # Converted to throw 2025-10-29
   vcver = throw "vcver has been removed, since it was an unused leaf package"; # added 2025-08-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 011a8d2ab565..3a3f353bd20a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20598,10 +20598,6 @@ self: super: with self; {
 
   unicorn = callPackage ../development/python-modules/unicorn { inherit (pkgs) unicorn; };
 
-  unicorn-angr = callPackage ../development/python-modules/unicorn-angr {
-    inherit (pkgs) unicorn-angr;
-  };
-
   unicrypto = callPackage ../development/python-modules/unicrypto { };
 
   unicurses = callPackage ../development/python-modules/unicurses { };
