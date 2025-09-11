From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] catch2: move to pkgs/by-name
Date: Thu, 11 Sep 2025 16:38:26 +0000
Message-ID: <442086.patch.6228cb6f3989@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/6228cb6f3989e518d70c074b158230ac1b85c093
X-GitHub-Login: qweered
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
index bc81bb5cb7c8..8e8ddc47eec8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1892,8 +1892,6 @@ with pkgs;
   capstone = callPackage ../development/libraries/capstone { };
   capstone_4 = callPackage ../development/libraries/capstone/4.nix { };
 
-  catch2 = callPackage ../development/libraries/catch2 { };
-
   ceres-solver = callPackage ../development/libraries/ceres-solver {
     gflags = null; # only required for examples/tests
   };
