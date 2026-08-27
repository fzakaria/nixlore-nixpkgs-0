From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] svn-all-fast-export: migrate to qt6
Date: Thu, 27 Aug 2026 12:06:01 +0000
Message-ID: <557029.patch.337ea024db67@nixpkgs.nixlore.dev>
In-Reply-To: <557029@nixpkgs.nixlore.dev>
References: <557029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557029/commits/337ea024db67d2c7477e64ab9c7e98d1425263c6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../svn-all-fast-export/default.nix                   | 11 +++++------
 pkgs/top-level/all-packages.nix                       |  4 +---
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/svn-all-fast-export/default.nix b/pkgs/applications/version-management/svn-all-fast-export/default.nix
index 71b450f442bb..a5a69cc512d8 100644
--- a/pkgs/applications/version-management/svn-all-fast-export/default.nix
+++ b/pkgs/applications/version-management/svn-all-fast-export/default.nix
@@ -2,9 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  qmake,
-  qtbase,
-  qttools,
+  qt6,
   subversion,
   apr,
 }:
@@ -24,13 +22,14 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    qmake
-    qttools
+    qt6.qmake
+    qt6.qttools
   ];
   buildInputs = [
     apr.dev
     subversion.dev
-    qtbase
+    qt6.qtbase
+    qt6.qt5compat
   ];
 
   qmakeFlags = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8511450f7d1d..271351df0b61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1109,9 +1109,7 @@ with pkgs;
 
   gitRepo = git-repo;
 
-  svn-all-fast-export =
-    libsForQt5.callPackage ../applications/version-management/svn-all-fast-export
-      { };
+  svn-all-fast-export = callPackage ../applications/version-management/svn-all-fast-export { };
 
   inherit (haskellPackages) git-annex;
 
