From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] llvmPackages_23: init from git
Date: Mon, 03 Aug 2026 03:39:35 +0000
Message-ID: <548663.patch.fa73cf447b22@nixpkgs.nixlore.dev>
In-Reply-To: <548663@nixpkgs.nixlore.dev>
References: <548663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548663/commits/fa73cf447b22ad1657be81da59fc3c36f1544692
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acccf0fdbf17421c9a940508114289362e788854)
---
 pkgs/development/compilers/llvm/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix             |  3 +++
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index e82f9bd7accc..362400008a26 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,10 +27,13 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.5".officialRelease.sha256 = "sha256-eunfMOH+HVpefZJ+CG7hXDoM+pi6iYvHpD3DoSAsjoE=";
-    "23.1.0-rc1".gitRelease = {
-      rev = "acdf320b78fcf075ddcf660b51cf18d5c0af755b";
-      rev-version = "23.1.0-rc1";
-      sha256 = "sha256-kSfy7IRgF/2HX5Fr3OS5LTXx7xm/iUx7tWb27e4wO+s=";
+    "23.1.0-rc1" = {
+      gitRelease = {
+        rev = "acdf320b78fcf075ddcf660b51cf18d5c0af755b";
+        rev-version = "23.1.0-rc1";
+        sha256 = "sha256-kSfy7IRgF/2HX5Fr3OS5LTXx7xm/iUx7tWb27e4wO+s=";
+      };
+      name = "23";
     };
   }
   // llvmVersions;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 863622227bc4..90a14da2bef3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4179,6 +4179,8 @@ with pkgs;
       bolt_22 = llvmPackages_22.bolt;
       flang_22 = llvmPackages_22.flang;
 
+      llvmPackages_23 = llvmPackagesSet."23";
+
       mkLLVMPackages = llvmPackagesSet.mkPackage;
     })
     llvmPackages_18
@@ -4213,6 +4215,7 @@ with pkgs;
     llvm_22
     bolt_22
     flang_22
+    llvmPackages_23
     mkLLVMPackages
     ;
 
