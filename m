From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] stdenv/cross: skip apple-sdk propagation for useiOSPrebuilt
Date: Tue, 21 Apr 2026 14:27:37 +0000
Message-ID: <512100.patch.0f32a409d767@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/0f32a409d767c4d588a41758e020dedf66eca99c
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iosSdkPkgs.clang wires the SDK itself; propagating apple-sdk would drag
in the full source-built Darwin bootstrap.
---
 pkgs/stdenv/cross/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index b9084cdd0cb2..ff6449092214 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -87,8 +87,8 @@ lib.init bootStages
         let
           inherit (stdenvNoCC) hostPlatform targetPlatform;
           baseStdenv = stdenvNoCC.override {
-            # Old ones run on wrong platform
-            extraBuildInputs = lib.optionals hostPlatform.isDarwin [
+            # iOSPrebuilt should skip the apple-sdk boostrap
+            extraBuildInputs = lib.optionals (hostPlatform.isDarwin && !hostPlatform.useiOSPrebuilt) [
               buildPackages.targetPackages.apple-sdk
             ];
 
