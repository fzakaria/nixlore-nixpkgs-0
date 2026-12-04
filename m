From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlton20210117Binary: unbreak on darwin
Date: Fri, 04 Dec 2026 05:27:15 +0000
Message-ID: <597349.patch.dbea0531b2fe@nixpkgs.nixlore.dev>
In-Reply-To: <597349@nixpkgs.nixlore.dev>
References: <597349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597349/commits/dbea0531b2fe7c2cff794081df9329d780e76805
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/compilers/mlton/20210117-binary.nix | 5 +----
 pkgs/development/compilers/mlton/default.nix         | 2 ++
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/mlton/20210117-binary.nix b/pkgs/development/compilers/mlton/20210117-binary.nix
index 75787975bfbe..56ea4e55dd20 100644
--- a/pkgs/development/compilers/mlton/20210117-binary.nix
+++ b/pkgs/development/compilers/mlton/20210117-binary.nix
@@ -78,8 +78,5 @@ stdenv.mkDerivation rec {
           $out/bin/$e
       done
     '';
-  # last successful hydra build on darwin was in 2025
-  meta = (import ./meta.nix { inherit lib; }) // {
-    broken = stdenv.hostPlatform.isDarwin;
-  };
+  meta = import ./meta.nix { inherit lib; };
 }
diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
index 89e4ee50a531..4f51bdfdbcb5 100644
--- a/pkgs/development/compilers/mlton/default.nix
+++ b/pkgs/development/compilers/mlton/default.nix
@@ -19,6 +19,8 @@ rec {
     version = "20210117";
     rev = "on-20210117-release";
     hash = "sha256-rqL8lnzVVR+5Hc7sWXK8dCXN92dU76qSoii3/4StODM=";
+    # https://github.com/MLton/mlton/issues/631
+    doCheck = !stdenv.hostPlatform.isDarwin;
   };
 
   mlton20241230Binary = callPackage ./20241230-binary.nix { };
