From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfortran15: pull from GCC NG
Date: Tue, 15 Jul 2025 03:06:03 +0000
Message-ID: <425281.patch.dced748ce4c7@nixpkgs.nixlore.dev>
In-Reply-To: <425281@nixpkgs.nixlore.dev>
References: <425281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425281/commits/dced748ce4c77f2f95f9185ccb2f9d53017eba16
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfortran15/package.nix | 10 ----------
 pkgs/top-level/all-packages.nix        |  4 ++++
 2 files changed, 4 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/by-name/gf/gfortran15/package.nix

diff --git a/pkgs/by-name/gf/gfortran15/package.nix b/pkgs/by-name/gf/gfortran15/package.nix
deleted file mode 100644
index 45b1581e0f9a..000000000000
--- a/pkgs/by-name/gf/gfortran15/package.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ wrapCC, gcc15 }:
-wrapCC (
-  gcc15.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f6cde488533..b8cf6950b765 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5014,10 +5014,14 @@ with pkgs;
     (rec {
       # NOTE: keep this with the "NG" label until we're ready to drop the monolithic GCC
       gccNGPackagesSet = recurseIntoAttrs (callPackages ../development/compilers/gcc/ng { });
+
       gccNGPackages_15 = gccNGPackagesSet."15";
+      gfortran15 = gccNGPackages_15.gfortran;
+
       mkGCCNGPackages = gccNGPackagesSet.mkPackage;
     })
     gccNGPackages_15
+    gfortran15
     mkGCCNGPackages
     ;
 
