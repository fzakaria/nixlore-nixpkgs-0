From: "Emin" <me@emin.chat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost192: init at 1.92.0
Date: Wed, 16 Sep 2026 06:52:47 +0000
Message-ID: <563790.patch.eec40e417837@nixpkgs.nixlore.dev>
In-Reply-To: <563790@nixpkgs.nixlore.dev>
References: <563790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563790/commits/eec40e41783768c87a38ff3e715cbb939b564cbe
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Emin <me@emin.chat>
---
 pkgs/development/libraries/boost/1.92.nix    | 26 ++++++++++++++++++++
 pkgs/development/libraries/boost/default.nix |  1 +
 pkgs/development/libraries/boost/generic.nix |  3 ++-
 pkgs/top-level/all-packages.nix              |  1 +
 4 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/boost/1.92.nix

diff --git a/pkgs/development/libraries/boost/1.92.nix b/pkgs/development/libraries/boost/1.92.nix
new file mode 100644
index 000000000000..920ea70f4bd2
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.92.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  callPackage,
+  fetchurl,
+  ...
+}@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    version = "1.92.0";
+
+    src =
+      let
+        underVersion = lib.replaceString "." "_" version;
+      in
+      fetchurl {
+        urls = [
+          "https://archives.boost.io/release/${version}/source/boost_${underVersion}.tar.bz2"
+          "mirror://sourceforge/boost/boost_${underVersion}.tar.bz2"
+        ];
+        # SHA256 from https://www.boost.org/releases/1.92.0/
+        sha256 = "5c1d40cb8e19adbf740a4ec2da35b3e58f3f5804b1dce44deb53df72193cbc6c";
+      };
+  }
+)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index c9eb8ec98b63..a1125aa67db5 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -32,4 +32,5 @@ in
   boost189 = makeBoost ./1.89.nix;
   boost190 = makeBoost ./1.90.nix;
   boost191 = makeBoost ./1.91.nix;
+  boost192 = makeBoost ./1.92.nix;
 }
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 2c43d778f60f..47585b4a0515 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -208,8 +208,9 @@ stdenv.mkDerivation {
     # Backports https://github.com/boostorg/context/pull/337 which fixes a regression that breaks
     # std::uncaught_exceptions for abandoned coroutines under libstdc++ and fcontext implementation.
     # This bug also caused subtle breakage in Nix. See https://github.com/NixOS/nix/issues/16174.
+    # The fix was merged upstream in time for 1.92.0.
     ++
-      lib.optional (lib.versionAtLeast version "1.88.0" && lib.versionOlder version "1.93.0")
+      lib.optional (lib.versionAtLeast version "1.88.0" && lib.versionOlder version "1.92.0")
         (fetchpatch {
           url = "https://github.com/boostorg/context/commit/5883212311535a0046031d74d1568ae173c1e35b.patch";
           relative = "include";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae5bfb3a631b..bf7ee3a852c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5418,6 +5418,7 @@ with pkgs;
     boost189
     boost190
     boost191
+    boost192
     ;
 
   boost = boost191;
