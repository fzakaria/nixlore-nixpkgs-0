From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-rig: add updateScript
Date: Mon, 23 Nov 2026 03:16:19 +0000
Message-ID: <591952.patch.44c277e29ab4@nixpkgs.nixlore.dev>
In-Reply-To: <591952@nixpkgs.nixlore.dev>
References: <591952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591952/commits/44c277e29ab47eb485b1ada70021a192729a5492
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-rig/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-rig/package.nix b/pkgs/by-name/ma/matrix-rig/package.nix
index d3b722d3624f..195e06c38dd5 100644
--- a/pkgs/by-name/ma/matrix-rig/package.nix
+++ b/pkgs/by-name/ma/matrix-rig/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "matrix-rig";
@@ -18,6 +19,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-Ovpb2exTFWP7BuQIo+e/CPqgYOE/SYL1K7gUygZVK8A=";
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
+
   meta = {
     description = "Vanity room ID generator for Matrix room v12 (MSC4291)";
     homepage = "https://github.com/tulir/matrix-rig";
