From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2ffi: llvmPackages_18 -> llvmPackages_21
Date: Thu, 23 Jul 2026 20:34:04 +0000
Message-ID: <545017.patch.c4c03e6dd97e@nixpkgs.nixlore.dev>
In-Reply-To: <545017@nixpkgs.nixlore.dev>
References: <545017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545017/commits/c4c03e6dd97ecde953c99695ff453e3c3acfc4d6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switch to the upstream llvm 21 branch. tested with the example code in
the README, which produces the correct output.
---
 pkgs/by-name/c2/c2ffi/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/c2/c2ffi/package.nix b/pkgs/by-name/c2/c2ffi/package.nix
index 375ee9b73fe3..7546cd752479 100644
--- a/pkgs/by-name/c2/c2ffi/package.nix
+++ b/pkgs/by-name/c2/c2ffi/package.nix
@@ -2,13 +2,13 @@
   lib,
   fetchFromGitHub,
   cmake,
-  llvmPackages_18,
+  llvmPackages_21,
   unstableGitUpdater,
 }:
 
 let
-  c2ffiBranch = "llvm-18.1.0";
-  llvmPackages = llvmPackages_18;
+  c2ffiBranch = "llvm-21.1.0";
+  llvmPackages = llvmPackages_21;
 in
 
 llvmPackages.stdenv.mkDerivation {
@@ -18,8 +18,8 @@ llvmPackages.stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "rpav";
     repo = "c2ffi";
-    rev = "d6eba0d91dfd58831e5c3133e868c62892595680";
-    hash = "sha256-9bRHsVdj0VOeJyEE9sdN4xKIRSrB05viAOoxjeqWW2Q=";
+    rev = "f52a6c90651cd5f2f5239b67b41fb9a7e4de1f2e";
+    hash = "sha256-9PUTuRmTuycHN1L4p9jiJnrymnD1EBctzHXeAJwzulY=";
   };
 
   passthru.updateScript = unstableGitUpdater {
