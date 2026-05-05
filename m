From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost191: init at 1.91.0
Date: Tue, 05 May 2026 20:02:04 +0000
Message-ID: <517008.patch.c206cd478dd4@nixpkgs.nixlore.dev>
In-Reply-To: <517008@nixpkgs.nixlore.dev>
References: <517008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517008/commits/c206cd478dd49807dfbe035929bf5d271321ed0b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boost-build/package.nix      |  4 +++-
 pkgs/development/libraries/boost/1.91.nix    | 21 ++++++++++++++++++++
 pkgs/development/libraries/boost/default.nix |  1 +
 pkgs/top-level/all-packages.nix              |  1 +
 4 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/boost/1.91.nix

diff --git a/pkgs/by-name/bo/boost-build/package.nix b/pkgs/by-name/bo/boost-build/package.nix
index f789f8c0cb82..188dea65626e 100644
--- a/pkgs/by-name/bo/boost-build/package.nix
+++ b/pkgs/by-name/bo/boost-build/package.nix
@@ -35,7 +35,9 @@ stdenv.mkDerivation {
   patches =
     useBoost.boostBuildPatches or [ ]
     ++ lib.optional (
-      useBoost ? version && lib.versionAtLeast useBoost.version "1.81"
+      useBoost ? version
+      && lib.versionAtLeast useBoost.version "1.81"
+      && lib.versionOlder useBoost.version "1.91"
     ) ./fix-clang-target.patch;
 
   postPatch =
diff --git a/pkgs/development/libraries/boost/1.91.nix b/pkgs/development/libraries/boost/1.91.nix
new file mode 100644
index 000000000000..e168957577fa
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.91.nix
@@ -0,0 +1,21 @@
+{ callPackage, fetchurl, ... }@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    version = "1.91.0";
+
+    src =
+      let
+        underVersion = builtins.replaceStrings [ "." ] [ "_" ] version;
+      in
+      fetchurl {
+        urls = [
+          "https://archives.boost.io/release/${version}/source/boost_${underVersion}.tar.bz2"
+          # "mirror://sourceforge/boost/boost_${underVersion}.tar.bz2" 1.91.0.beta1 is available, but not 1.91.0
+        ];
+        # SHA256 from https://www.boost.org/releases/1.91.0/
+        sha256 = "de5e6b0e4913395c6bdfa90537febd9028ea4c0735d2cdb0cd9b45d5f51264f5";
+      };
+  }
+)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index 930cfab4e8bf..c9eb8ec98b63 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -31,4 +31,5 @@ in
   boost188 = makeBoost ./1.88.nix;
   boost189 = makeBoost ./1.89.nix;
   boost190 = makeBoost ./1.90.nix;
+  boost191 = makeBoost ./1.91.nix;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c100cad36f44..b75f616d30be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6037,6 +6037,7 @@ with pkgs;
     boost188
     boost189
     boost190
+    boost191
     ;
 
   boost = boost189;
