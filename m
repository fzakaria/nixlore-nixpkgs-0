From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prevail: rename from ebpf-verifier; unstable-2023-07-15 -> 0.2.0
Date: Wed, 01 Apr 2026 08:28:58 +0000
Message-ID: <505643.patch.cf18e132dc2b@nixpkgs.nixlore.dev>
In-Reply-To: <505643@nixpkgs.nixlore.dev>
References: <505643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505643/commits/cf18e132dc2b6ff7ae8e02ab53ce2377751afda5
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prevail/package.nix           | 75 +++++++++++++++++++
 .../prevail/remove-fetchcontent-usage.patch   | 25 +++++++
 .../networking/ebpf-verifier/default.nix      | 59 ---------------
 .../remove-fetchcontent-usage.patch           | 14 ----
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 -
 6 files changed, 101 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/pr/prevail/package.nix
 create mode 100644 pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch
 delete mode 100644 pkgs/tools/networking/ebpf-verifier/default.nix
 delete mode 100644 pkgs/tools/networking/ebpf-verifier/remove-fetchcontent-usage.patch

diff --git a/pkgs/by-name/pr/prevail/package.nix b/pkgs/by-name/pr/prevail/package.nix
new file mode 100644
index 000000000000..dc0228506381
--- /dev/null
+++ b/pkgs/by-name/pr/prevail/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  catch2_3,
+  microsoft-gsl,
+  pkg-config,
+  replaceVars,
+  yaml-cpp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prevail";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "vbpf";
+    repo = "prevail";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-qlQSoz9GE2Z2rzmrPIj+HnIQmNxiBSgvR40FR9psuDc=";
+  };
+
+  patches = [
+    (replaceVars ./remove-fetchcontent-usage.patch {
+      # We will download them instead of cmake's fetchContent
+      catch2Src = catch2_3.src;
+      gslSrc = microsoft-gsl.src;
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [
+    boost
+    yaml-cpp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "prevail_ENABLE_TESTS" finalAttrs.doCheck)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp ../bin/prevail $out/bin/prevail
+
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    pushd ..
+    bin/tests
+    popd
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "eBPF verifier based on abstract interpretation";
+    homepage = "https://github.com/vbpf/prevail";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+    mainProgram = "prevail";
+  };
+})
diff --git a/pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch b/pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch
new file mode 100644
index 000000000000..84827c87db01
--- /dev/null
+++ b/pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch
@@ -0,0 +1,25 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -75,9 +75,7 @@
+ endif ()
+ 
+ FetchContent_Declare(GSL
+-  GIT_REPOSITORY "https://github.com/microsoft/GSL"
+-  GIT_TAG "v4.2.0"
+-  GIT_SHALLOW ON
++  SOURCE_DIR "@gslSrc@"
+ )
+ set(GSL_INSTALL ON CACHE BOOL "Force GSL install to vendor it with prevail" FORCE)
+ set(GSL_TEST OFF CACHE BOOL "Skip GSL tests when building as a dependency" FORCE)
+@@ -196,9 +194,7 @@
+ # Tests
+ if (prevail_ENABLE_TESTS)
+   FetchContent_Declare(Catch2
+-    GIT_REPOSITORY "https://github.com/catchorg/Catch2.git"
+-    GIT_TAG "v3.13.0"
+-    GIT_SHALLOW ON
++    SOURCE_DIR "@catch2Src@"
+   )
+   FetchContent_MakeAvailable(Catch2)
+ 
diff --git a/pkgs/tools/networking/ebpf-verifier/default.nix b/pkgs/tools/networking/ebpf-verifier/default.nix
deleted file mode 100644
index b672d2c6297f..000000000000
--- a/pkgs/tools/networking/ebpf-verifier/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost,
-  cmake,
-  catch2,
-  pkg-config,
-  replaceVars,
-  yaml-cpp,
-}:
-
-stdenv.mkDerivation {
-  pname = "ebpf-verifier";
-  version = "unstable-2023-07-15";
-
-  src = fetchFromGitHub {
-    owner = "vbpf";
-    repo = "ebpf-verifier";
-    rev = "de14d3aa3cd2845b621faf32b599766a66e158cf";
-    fetchSubmodules = true;
-    hash = "sha256-gnxB8ZLbTyIYpd61T57LPKFm1MHufeVEq/qN9pu2Vpk=";
-  };
-
-  patches = [
-    (replaceVars ./remove-fetchcontent-usage.patch {
-      # We will download them instead of cmake's fetchContent
-      catch2Src = catch2.src;
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ];
-
-  buildInputs = [
-    boost
-    yaml-cpp
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp ../check $out/bin/ebpf-verifier
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "eBPF verifier based on abstract interpretation";
-    homepage = "https://github.com/vbpf/ebpf-verifier";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    mainProgram = "ebpf-verifier";
-  };
-}
diff --git a/pkgs/tools/networking/ebpf-verifier/remove-fetchcontent-usage.patch b/pkgs/tools/networking/ebpf-verifier/remove-fetchcontent-usage.patch
deleted file mode 100644
index 8a4af1bee19a..000000000000
--- a/pkgs/tools/networking/ebpf-verifier/remove-fetchcontent-usage.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index d7cf256..cb94e5a 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -6,8 +6,7 @@ project(ebpf_verifier)
- include(FetchContent)
- FetchContent_Declare(
-   Catch2
--  GIT_REPOSITORY https://github.com/catchorg/Catch2.git
--  GIT_TAG        ac93f1943762f6fc92f0dc5bac0d720a33a27530
-+  SOURCE_DIR @catch2Src@
- )
- FetchContent_MakeAvailable(Catch2)
- 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af491f9d8642..ad68c1bac00a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -622,6 +622,7 @@ mapAliases {
   e17gtk = throw "'e17gtk' has been removed because it was archived upstream."; # Added 2026-01-15
   eask = throw "'eask' has been renamed to/replaced by 'eask-cli'"; # Converted to throw 2025-10-27
   easyloggingpp = throw "easyloggingpp has been removed, as it is deprecated upstream and does not build with CMake 4"; # Added 2025-09-17
+  ebpf-verifier = warnAlias "'ebpf-verifier' has been renamed to 'prevail'" prevail; # Added 2026-04-01
   EBTKS = throw "'EBTKS' has been renamed to/replaced by 'ebtks'"; # Converted to throw 2025-10-27
   ec2-utils = throw "'ec2-utils' has been renamed to/replaced by 'amazon-ec2-utils'"; # Converted to throw 2025-10-27
   ecryptfs = throw "'ecryptfs' has been removed due to lack of maintenance. Consider using 'fscrypt', 'gocryptfs' or 'cryfs' instead."; # Added 2026-01-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4380dac2f84f..5e9f7a877096 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -349,10 +349,6 @@ with pkgs;
 
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
 
-  ebpf-verifier = callPackage ../tools/networking/ebpf-verifier {
-    catch2 = catch2_3;
-  };
-
   enochecker-test = with python3Packages; callPackage ../development/tools/enochecker-test { };
 
   inherit (gridlock) nyarr;
