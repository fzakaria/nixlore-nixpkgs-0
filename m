From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygo: 0.43.0 -> 0.44.0
Date: Mon, 16 Nov 2026 08:42:04 +0000
Message-ID: <588931.patch.28345f5133d7@nixpkgs.nixlore.dev>
In-Reply-To: <588931@nixpkgs.nixlore.dev>
References: <588931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588931/commits/28345f5133d7ed4a70c0ed9a0dd7a3af894feb81
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygo/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index 72174c99d969..e9c3e075f3a6 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -4,7 +4,7 @@
   buildGo127Module,
   fetchFromGitHub,
   makeWrapper,
-  llvmPackages_22,
+  llvmPackages_23,
   go_1_27,
   xar,
   binaryen,
@@ -21,7 +21,7 @@ let
   buildGoModule = buildGo127Module;
   go = go_1_27;
   llvmMajor = lib.versions.major llvm.version;
-  inherit (llvmPackages_22)
+  inherit (llvmPackages_23)
     llvm
     clang
     compiler-rt
@@ -38,7 +38,7 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "tinygo";
-  version = "0.43.0";
+  version = "0.44.0";
 
   __structuredAttrs = true;
 
@@ -46,7 +46,7 @@ buildGoModule (finalAttrs: {
     owner = "tinygo-org";
     repo = "tinygo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TB0M1MCDIsDGfNHm5XJu9Cip/M6XxQ6zjcjRI+W5o/I=";
+    hash = "sha256-Qf8/PtNaUdZEz8nn8oYdj0MWoSGzzHPC3AsjNo7zmRs=";
     fetchSubmodules = true;
     # The public hydra server on `hydra.nixos.org` is configured with
     # `max_output_size` of 3GB. The purpose of this `postFetch` step
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-GkFyLorvYJ6pr1eNqV7AodilnJxitncnaaZDEav6jCo=";
+  vendorHash = "sha256-PWU4bZOPdFFXDPG6FN8LbdJ0nKAri8o03nizvZ5rSWM=";
 
   patches = [
     ./Makefiles.patch
