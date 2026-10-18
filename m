From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zig, zls: default to 0.17
Date: Sun, 18 Oct 2026 21:02:31 +0000
Message-ID: <575750.patch.ab963cd4619c@nixpkgs.nixlore.dev>
In-Reply-To: <575750@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750/commits/ab963cd4619cb3d5fff3f73e0e8e00fd99a3a3e7
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix    | 4 ++--
 pkgs/development/compilers/arocc/default.nix                  | 4 ++--
 pkgs/top-level/all-packages.nix                               | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index 82ff9db40a82..222613e5787e 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -5,7 +5,7 @@
   nix-update-script,
   openssl,
   perl,
-  zig,
+  zig_0_16,
   gitMinimal,
   pkg-config,
   stdenv,
@@ -45,7 +45,7 @@ let
       perl
       rustPlatform.bindgenHook
       writableTmpDirAsHomeHook
-      zig
+      zig_0_16
     ];
 
     dontUseZigConfigure = true;
diff --git a/pkgs/development/compilers/arocc/default.nix b/pkgs/development/compilers/arocc/default.nix
index a017b60b9a4e..814fcb11522a 100644
--- a/pkgs/development/compilers/arocc/default.nix
+++ b/pkgs/development/compilers/arocc/default.nix
@@ -2,12 +2,12 @@
   lib,
   fetchFromGitHub,
   callPackage,
-  zig,
+  zig_0_16,
 }:
 let
   versions = [
     {
-      inherit zig;
+      zig = zig_0_16;
       version = "0-unstable-2026-04-02";
       src = fetchFromGitHub {
         owner = "Vexu";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e18efa5edd2c..6db4e2185700 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6707,7 +6707,7 @@ with pkgs;
     ;
 
   # If this is updated, the default zls version should also be updated to match the default zig version.
-  zig = zig_0_16;
+  zig = zig_0_17;
 
   zigStdenv = if stdenv.cc.isZig then stdenv else lowPrio zig.passthru.stdenv;
 
@@ -6719,7 +6719,7 @@ with pkgs;
     ;
 
   # This should be kept updated to ensure the default zls version matches the default zig version.
-  zls = zls_0_16;
+  zls = zls_0_17;
 
   libzint = zint-qt.override { withGUI = false; };
 
