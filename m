From: "Boosted-Bonobo" <boostedbonobo1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] boost188: move to by-name
Date: Mon, 10 Nov 2025 10:24:12 +0000
Message-ID: <460301.patch.54a5fa81c384@nixpkgs.nixlore.dev>
In-Reply-To: <460301@nixpkgs.nixlore.dev>
References: <460301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460301/commits/54a5fa81c3844d0e7a3dca1f709c27e0f943143f
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boost188/package.nix      | 34 +++++++++++++++++++++++
 pkgs/development/libraries/boost/1.88.nix | 19 -------------
 2 files changed, 34 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/bo/boost188/package.nix
 delete mode 100644 pkgs/development/libraries/boost/1.88.nix

diff --git a/pkgs/by-name/bo/boost188/package.nix b/pkgs/by-name/bo/boost188/package.nix
new file mode 100644
index 000000000000..97980af19555
--- /dev/null
+++ b/pkgs/by-name/bo/boost188/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  callPackage,
+  boost-build,
+  fetchurl,
+  ...
+}@args:
+
+lib.fix (
+  self:
+  let
+    boost = import ../boost/package.nix;
+  in
+  callPackage boost (
+    args
+    // {
+      version = "1.88.0";
+      src = fetchurl {
+        urls = [
+          "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] self.version}.tar.bz2"
+          "https://boostorg.jfrog.io/artifactory/main/release/${self.version}/source/boost_${
+            builtins.replaceStrings [ "." ] [ "_" ] self.version
+          }.tar.bz2"
+        ];
+        hash = "sha256-RtnSwGY3shknCHfJ4WFVy9AVttyENJrwZMCI6bWxL3s=";
+      };
+      boost-build = boost-build.override {
+        # useBoost allows us passing in src and version from
+        # the derivation we are building to get a matching b2 version.
+        useBoost = self;
+      };
+    }
+  )
+)
diff --git a/pkgs/development/libraries/boost/1.88.nix b/pkgs/development/libraries/boost/1.88.nix
deleted file mode 100644
index d261ba812166..000000000000
--- a/pkgs/development/libraries/boost/1.88.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ callPackage, fetchurl, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // rec {
-    version = "1.88.0";
-
-    src = fetchurl {
-      urls = [
-        "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.bz2"
-        "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${
-          builtins.replaceStrings [ "." ] [ "_" ] version
-        }.tar.bz2"
-      ];
-      # SHA256 from http://www.boost.org/users/history/version_1_88_0.html
-      sha256 = "46d9d2c06637b219270877c9e16155cbd015b6dc84349af064c088e9b5b12f7b";
-    };
-  }
-)
