From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: use buildGoModule instead of buildGoModule.override { go = go_1_26; }
Date: Sat, 21 Mar 2026 12:01:06 +0000
Message-ID: <501921.patch.1ea6ee81789e@nixpkgs.nixlore.dev>
In-Reply-To: <501921@nixpkgs.nixlore.dev>
References: <501921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501921/commits/1ea6ee81789ef527f9f9d63b8d43c7086d637758
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildGoModule is already buildGo126Module, so the override is redundant.
---
 pkgs/by-name/fl/fluxcd/package.nix                  | 3 +--
 pkgs/by-name/ta/tailscale-gitops-pusher/package.nix | 3 +--
 pkgs/by-name/ta/tailscale-nginx-auth/package.nix    | 3 +--
 pkgs/by-name/ta/tailscale/package.nix               | 3 +--
 4 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 3f742a5b23ce..c8944693d01a 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -6,7 +6,6 @@
   lib,
   stdenv,
   writableTmpDirAsHomeHook,
-  go_1_26,
 }:
 
 let
@@ -22,7 +21,7 @@ let
   };
 in
 
-buildGoModule.override { go = go_1_26; } rec {
+buildGoModule rec {
   pname = "fluxcd";
   inherit vendorHash version;
 
diff --git a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
index a94b4d3ade29..e8821359fff2 100644
--- a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
+++ b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
@@ -2,10 +2,9 @@
   lib,
   tailscale,
   buildGoModule,
-  go_1_26,
 }:
 
-buildGoModule.override { go = go_1_26; } {
+buildGoModule {
   pname = "tailscale-gitops-pusher";
   inherit (tailscale) version;
 
diff --git a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
index 6284eef9e68b..bdfc03cd8a68 100644
--- a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
+++ b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
@@ -2,11 +2,10 @@
   lib,
   stdenv,
   buildGoModule,
-  go_1_26,
   tailscale,
 }:
 
-buildGoModule.override { go = go_1_26; } {
+buildGoModule {
   pname = "tailscale-nginx-auth";
   inherit (tailscale) version src vendorHash;
 
diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index c437c4259b0a..e7a7a7b53e22 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -3,7 +3,6 @@
   stdenv,
 
   buildGoModule,
-  go_1_26,
   fetchFromGitHub,
 
   makeWrapper,
@@ -23,7 +22,7 @@
   tailscale-nginx-auth,
 }:
 
-buildGoModule.override { go = go_1_26; } (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "tailscale";
   version = "1.96.3";
 
