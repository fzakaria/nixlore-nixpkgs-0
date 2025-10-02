From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy: fix build by using go 1.24
Date: Thu, 02 Oct 2025 20:08:53 +0000
Message-ID: <448066.patch.75159e0e81fa@nixpkgs.nixlore.dev>
In-Reply-To: <448066@nixpkgs.nixlore.dev>
References: <448066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448066/commits/75159e0e81fafc95d5cfdb7e986ef587a6a201ec
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed upstream issue https://github.com/envoyproxy/envoy/issues/41337
Meanwhile we can use older Go

Also FOD values got stale and needed update
(https://github.com/NixOS/nixpkgs/issues/438433 is older instance of it,
but got broken again)
---
 pkgs/by-name/en/envoy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index a455b4620a37..738f1b5fd606 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -12,7 +12,7 @@
   rustPlatform,
   cmake,
   gn,
-  go,
+  go_1_24,
   openjdk11_headless,
   ninja,
   patchelf,
@@ -50,8 +50,8 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-pih2EaVFDSTaCDpqkVSt39wBFGc4MFrhc1BioeHBp+w=";
-        aarch64-linux = "sha256-RpgZSsDJctTzqm8M3u0+jyEi51HaNC2RZH0Hrelovo8=";
+        x86_64-linux = "sha256-xBSSDxvp6VjZt+Fc62/eP5Z2WWfpkAGl1Z+PupyDpg4=";
+        aarch64-linux = "sha256-2g8x12zkyZyjkv5NubG4bVmiLiN8uoEZ33e6Azd1guw=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
 
@@ -124,7 +124,7 @@ buildBazelPackage rec {
     cmake
     python3
     gn
-    go
+    go_1_24
     jdk
     ninja
     patchelf
