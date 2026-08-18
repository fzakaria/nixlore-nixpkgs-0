From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rift-wm: add passthru.updateScript
Date: Tue, 18 Aug 2026 14:18:43 +0000
Message-ID: <553940.patch.09568a339375@nixpkgs.nixlore.dev>
In-Reply-To: <553940@nixpkgs.nixlore.dev>
References: <553940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553940/commits/09568a339375e9fdec69a74c75bdcb779d5c0015
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/NixOS/nixpkgs/pull/545903
---
 pkgs/by-name/ri/rift-wm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index 981b86abaa4b..82cfcb681f0e 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   apple-sdk,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,6 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-eb3Z5NIUusJApQWa6sDMRP//Y0BOToQsEIhQqqR728o=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tiling window manager for macos";
     homepage = "https://github.com/acsandmann/rift";
