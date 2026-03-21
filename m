From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] catppuccin-whiskers: add update script
Date: Sat, 21 Mar 2026 10:59:55 +0000
Message-ID: <501906.patch.fe837b6c78ef@nixpkgs.nixlore.dev>
In-Reply-To: <501906@nixpkgs.nixlore.dev>
References: <501906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501906/commits/fe837b6c78ef115cdc04bc1a1597940e397dc3c3
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-whiskers/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/catppuccin-whiskers/package.nix b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
index e5802acdfaf9..7d28f73047ca 100644
--- a/pkgs/by-name/ca/catppuccin-whiskers/package.nix
+++ b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  nix-update-script,
 }:
 let
   version = "2.9.0";
@@ -19,6 +20,8 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-40IPDdxKTWYxsCfsECsXDGwfxXiTEIelxIGAFv3xlU4=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/catppuccin/whiskers";
     description = "Templating tool to simplify the creation of Catppuccin ports";
