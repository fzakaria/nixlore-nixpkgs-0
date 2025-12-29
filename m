From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] llvmPackages_git: 22.0.0-unstable-2025-11-30 -> 22.0.0-unstable-2025-12-07
Date: Mon, 29 Dec 2025 15:53:53 +0000
Message-ID: <475081.patch.0b12b6924f94@nixpkgs.nixlore.dev>
In-Reply-To: <475081@nixpkgs.nixlore.dev>
References: <475081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475081/commits/0b12b6924f94b1fc2e62cc3388113b45ea7a8a84
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e237f3ede830b054c8d1788aa12c3980de9b3366)
---
 pkgs/development/compilers/llvm/common/clang/default.nix | 4 +++-
 pkgs/development/compilers/llvm/default.nix              | 6 +++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 316a9e81f0ed..4581a9bf8652 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -234,8 +234,10 @@ stdenv.mkDerivation (
     + (lib.optionalString (lib.versionOlder release_version "15") ''
       mv $out/share/scan-view/*.py $python/share/scan-view
     '')
-    + ''
+    + lib.optionalString (lib.versionOlder release_version "22") ''
       rm $out/bin/c-index-test
+    ''
+    + ''
       patchShebangs $python/bin
 
       mkdir -p $dev/bin
diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index e5aa1e7d81e5..4308fb737d6a 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "81c5d468cf00d6e41112fba6c89d6c40013bcbda";
-      rev-version = "22.0.0-unstable-2025-11-30";
-      sha256 = "sha256-aZdPGmj+02pQPjvIlJyn9DEKCiIHjLaethxRUa2MWHE=";
+      rev = "fc92e4dec9a6dfcb4fb77d863d0bf1dbc53033e5";
+      rev-version = "22.0.0-unstable-2025-12-07";
+      sha256 = "sha256-ntcaJgSG22tIDTBUVEwx+6ksQrWR6YHDwbUOls06JEE=";
     };
   }
   // llvmVersions;
