From: "nara csutora" <numi@nara.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golink: 1.0.0 -> 1.0.0-unstable-2026-07-03
Date: Thu, 16 Jul 2026 18:39:17 +0000
Message-ID: <542675.patch.87c6ada75036@nixpkgs.nixlore.dev>
In-Reply-To: <542675@nixpkgs.nixlore.dev>
References: <542675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542675/commits/87c6ada7503662cf22c278e5d87b232bda474676
X-GitHub-Login: csutora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the v1.0.0 tag is stuck on tailscale v1.78 (main has v1.96), which current headscale rejects (minimum client version v1.80), so golink from nixpkgs silently fails to join headscale tailnets, while appearing healthy. upstream develops on main and has not tagged since 2025-01. added an update script so the package tracks main going forward.

Assisted-by: Claude Code (claude-fable-5)
---
 pkgs/by-name/go/golink/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/golink/package.nix b/pkgs/by-name/go/golink/package.nix
index 2ae8a78b0334..526cde434ce7 100644
--- a/pkgs/by-name/go/golink/package.nix
+++ b/pkgs/by-name/go/golink/package.nix
@@ -1,22 +1,22 @@
 {
-  git,
   lib,
   buildGoModule,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "golink";
-  version = "1.0.0";
+  version = "1.0.0-unstable-2026-07-03";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "golink";
-    tag = "v${version}";
-    hash = "sha256-cIml0ewF5j2cQySLHkMmV1rl7cVH8wuoPFeFDCARi1A=";
+    rev = "30223ca66c2dad29356b6266254e1bf4af921f28";
+    hash = "sha256-hp886p94NHA8u3021horHFf6tGa8x8gWdeNA1XnQZ6E=";
   };
 
-  vendorHash = "sha256-QIAkmqXWH3X2dIoWyVcqFXVHBwzyv1dNPfdkzD5LuSE=";
+  vendorHash = "sha256-7Ykb2YPrHwwBrWuufFwGTT9mQFzIRkiBiNlLvqpr+wo=";
 
   overrideModAttrs = old: {
     # netdb.go allows /etc/protocols and /etc/services to not exist and happily proceeds, but it panic()s if they exist but return permission denied.
@@ -30,6 +30,8 @@ buildGoModule rec {
     "-w"
   ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Private shortlink service for tailnets";
     homepage = "https://github.com/tailscale/golink";
