From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] catch2: move to pkgs/by-name
Date: Wed, 20 Aug 2025 19:25:11 +0000
Message-ID: <435366.patch.638d0c828f7d@nixpkgs.nixlore.dev>
In-Reply-To: <435366@nixpkgs.nixlore.dev>
References: <435366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435366/commits/638d0c828f7d502caddf513d535b0df818fab683
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catch2/package.nix            | 32 +++++++++++++++++++
 pkgs/development/libraries/catch2/default.nix | 32 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/ca/catch2/package.nix
 delete mode 100644 pkgs/development/libraries/catch2/default.nix

diff --git a/pkgs/by-name/ca/catch2/package.nix b/pkgs/by-name/ca/catch2/package.nix
new file mode 100644
index 000000000000..087ad0923f26
--- /dev/null
+++ b/pkgs/by-name/ca/catch2/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "catch2";
+  version = "2.13.10";
+
+  src = fetchFromGitHub {
+    owner = "catchorg";
+    repo = "Catch2";
+    rev = "v${version}";
+    sha256 = "sha256-XnT2ziES94Y4uzWmaxSw7nWegJFQjAqFUG8PkwK5nLU=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-H.." ];
+
+  meta = with lib; {
+    description = "Multi-paradigm automated test framework for C++ and Objective-C (and, maybe, C)";
+    homepage = "http://catch-lib.net";
+    license = licenses.boost;
+    maintainers = with maintainers; [
+      edwtjo
+    ];
+    platforms = with platforms; unix ++ windows;
+  };
+}
diff --git a/pkgs/development/libraries/catch2/default.nix b/pkgs/development/libraries/catch2/default.nix
deleted file mode 100644
index 087ad0923f26..000000000000
--- a/pkgs/development/libraries/catch2/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "catch2";
-  version = "2.13.10";
-
-  src = fetchFromGitHub {
-    owner = "catchorg";
-    repo = "Catch2";
-    rev = "v${version}";
-    sha256 = "sha256-XnT2ziES94Y4uzWmaxSw7nWegJFQjAqFUG8PkwK5nLU=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [ "-H.." ];
-
-  meta = with lib; {
-    description = "Multi-paradigm automated test framework for C++ and Objective-C (and, maybe, C)";
-    homepage = "http://catch-lib.net";
-    license = licenses.boost;
-    maintainers = with maintainers; [
-      edwtjo
-    ];
-    platforms = with platforms; unix ++ windows;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c50fe64341f..6d3b90a01f78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1901,8 +1901,6 @@ with pkgs;
   capstone = callPackage ../development/libraries/capstone { };
   capstone_4 = callPackage ../development/libraries/capstone/4.nix { };
 
-  catch2 = callPackage ../development/libraries/catch2 { };
-
   ceres-solver = callPackage ../development/libraries/ceres-solver {
     gflags = null; # only required for examples/tests
   };
