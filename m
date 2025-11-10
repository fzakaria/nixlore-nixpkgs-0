From: "Boosted-Bonobo" <boostedbonobo1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] boost189: move to by-name
Date: Mon, 10 Nov 2025 10:24:11 +0000
Message-ID: <460301.patch.e0e2154d477e@nixpkgs.nixlore.dev>
In-Reply-To: <460301@nixpkgs.nixlore.dev>
References: <460301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460301/commits/e0e2154d477e75c6151ff6e2e8e8e089398aaef1
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boost189/package.nix         | 34 ++++++++++++++++++++
 pkgs/development/libraries/boost/1.89.nix    | 19 -----------
 pkgs/development/libraries/boost/default.nix | 34 --------------------
 pkgs/top-level/all-packages.nix              | 14 --------
 4 files changed, 34 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/bo/boost189/package.nix
 delete mode 100644 pkgs/development/libraries/boost/1.89.nix
 delete mode 100644 pkgs/development/libraries/boost/default.nix

diff --git a/pkgs/by-name/bo/boost189/package.nix b/pkgs/by-name/bo/boost189/package.nix
new file mode 100644
index 000000000000..7df3f5211b6a
--- /dev/null
+++ b/pkgs/by-name/bo/boost189/package.nix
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
+      version = "1.89.0";
+      src = fetchurl {
+        urls = [
+          "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] self.version}.tar.bz2"
+          "https://boostorg.jfrog.io/artifactory/main/release/${self.version}/source/boost_${
+            builtins.replaceStrings [ "." ] [ "_" ] self.version
+          }.tar.bz2"
+        ];
+        hash = "sha256-haM/oiYhtPMU+OheGl4qk2PSLk9JkpJdS7O8YxtaDHo=";
+      };
+      boost-build = boost-build.override {
+        # useBoost allows us passing in src and version from
+        # the derivation we are building to get a matching b2 version.
+        useBoost = self;
+      };
+    }
+  )
+)
diff --git a/pkgs/development/libraries/boost/1.89.nix b/pkgs/development/libraries/boost/1.89.nix
deleted file mode 100644
index 4a6611faa3af..000000000000
--- a/pkgs/development/libraries/boost/1.89.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ callPackage, fetchurl, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // rec {
-    version = "1.89.0";
-
-    src = fetchurl {
-      urls = [
-        "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.bz2"
-        "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${
-          builtins.replaceStrings [ "." ] [ "_" ] version
-        }.tar.bz2"
-      ];
-      # SHA256 from http://www.boost.org/users/history/version_1_89_0.html
-      sha256 = "85a33fa22621b4f314f8e85e1a5e2a9363d22e4f4992925d4bb3bc631b5a0c7a";
-    };
-  }
-)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
deleted file mode 100644
index db7a48fc3aa5..000000000000
--- a/pkgs/development/libraries/boost/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  callPackage,
-  boost-build,
-  fetchurl,
-}:
-
-let
-  makeBoost =
-    file:
-    lib.fix (
-      self:
-      callPackage file {
-        boost-build = boost-build.override {
-          # useBoost allows us passing in src and version from
-          # the derivation we are building to get a matching b2 version.
-          useBoost = self;
-        };
-      }
-    );
-in
-{
-  boost177 = makeBoost ./1.77.nix;
-  boost178 = makeBoost ./1.78.nix;
-  boost179 = makeBoost ./1.79.nix;
-  boost180 = makeBoost ./1.80.nix;
-  boost181 = makeBoost ./1.81.nix;
-  boost182 = makeBoost ./1.82.nix;
-  boost183 = makeBoost ./1.83.nix;
-  boost186 = makeBoost ./1.86.nix;
-  boost187 = makeBoost ./1.87.nix;
-  boost188 = makeBoost ./1.88.nix;
-  boost189 = makeBoost ./1.89.nix;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 595f98e9eb3d..7ed607718210 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6910,20 +6910,6 @@ with pkgs;
     else
       callPackage ../os-specific/linux/bionic-prebuilt { };
 
-  inherit (callPackage ../development/libraries/boost { inherit (buildPackages) boost-build; })
-    boost177
-    boost178
-    boost179
-    boost180
-    boost181
-    boost182
-    boost183
-    boost186
-    boost187
-    boost188
-    boost189
-    ;
-
   boost = boost187;
 
   botanEsdm = botan3.override { withEsdm = true; };
