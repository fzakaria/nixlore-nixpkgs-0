From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flang_22: don't apply superfluous use-xflang-*.patch
Date: Mon, 30 Nov 2026 07:31:07 +0000
Message-ID: <595439.patch.19cbecfdbc7b@nixpkgs.nixlore.dev>
In-Reply-To: <595439@nixpkgs.nixlore.dev>
References: <595439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595439/commits/19cbecfdbc7b75c029b628109c36e5388182924b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/355509079/step/4/log/tail
---
 pkgs/development/compilers/llvm/common/default.nix | 5 +----
 pkgs/development/compilers/llvm/common/patches.nix | 1 +
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 9afc972ce7c3..433ddc1b2856 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -488,13 +488,10 @@ makeScopeWithSplicing' {
         # are only needed up to LLVM 21 because upstream merged equivalent
         # behaviour into LLVM 22.
         flangDriverPatches =
-          lib.optionals (lib.versionAtLeast metadata.release_version "20") [
-            (metadata.getVersionFile "flang/use-xflang-in-diagnostics.patch")
-          ]
-          ++
             lib.optionals
               (lib.versionAtLeast metadata.release_version "20" && lib.versionOlder metadata.release_version "22")
               [
+                (metadata.getVersionFile "flang/use-xflang-in-diagnostics.patch")
                 (metadata.getVersionFile "flang/warn-on-fbuiltin-and-fno-builtin.patch")
                 (metadata.getVersionFile "flang/accept-and-ignore-some-gfortran-optimization-flags.patch")
               ];
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index 7cca681df141..16be1bc4178c 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -247,6 +247,7 @@
   "flang/use-xflang-in-diagnostics.patch" = [
     {
       after = "20";
+      before = "22";
       path = ../21;
     }
   ];
