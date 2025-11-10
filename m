From: "Boosted-Bonobo" <boostedbonobo1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] boost187: move to by-name
Date: Mon, 10 Nov 2025 10:24:13 +0000
Message-ID: <460301.patch.6e89e86259ea@nixpkgs.nixlore.dev>
In-Reply-To: <460301@nixpkgs.nixlore.dev>
References: <460301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460301/commits/6e89e86259ea0a4e939272b5237600cab9935b8b
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boost187/package.nix      | 34 +++++++++++++++++++++++
 pkgs/development/libraries/boost/1.87.nix | 19 -------------
 2 files changed, 34 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/bo/boost187/package.nix
 delete mode 100644 pkgs/development/libraries/boost/1.87.nix

diff --git a/pkgs/by-name/bo/boost187/package.nix b/pkgs/by-name/bo/boost187/package.nix
new file mode 100644
index 000000000000..d2279f5b9a80
--- /dev/null
+++ b/pkgs/by-name/bo/boost187/package.nix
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
+      version = "1.87.0";
+      src = fetchurl {
+        urls = [
+          "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] self.version}.tar.bz2"
+          "https://boostorg.jfrog.io/artifactory/main/release/${self.version}/source/boost_${
+            builtins.replaceStrings [ "." ] [ "_" ] self.version
+          }.tar.bz2"
+        ];
+        hash = "sha256-r1e+JctMT0tBPtaS/jeK/7Q1LqUPvilKEe9Uj01SfYk=";
+      };
+      boost-build = boost-build.override {
+        # useBoost allows us passing in src and version from
+        # the derivation we are building to get a matching b2 version.
+        useBoost = self;
+      };
+    }
+  )
+)
diff --git a/pkgs/development/libraries/boost/1.87.nix b/pkgs/development/libraries/boost/1.87.nix
deleted file mode 100644
index 0e0db3418496..000000000000
--- a/pkgs/development/libraries/boost/1.87.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ callPackage, fetchurl, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // rec {
-    version = "1.87.0";
-
-    src = fetchurl {
-      urls = [
-        "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.bz2"
-        "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${
-          builtins.replaceStrings [ "." ] [ "_" ] version
-        }.tar.bz2"
-      ];
-      # SHA256 from http://www.boost.org/users/history/version_1_87_0.html
-      sha256 = "af57be25cb4c4f4b413ed692fe378affb4352ea50fbe294a11ef548f4d527d89";
-    };
-  }
-)
