From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feishin: add update script
Date: Mon, 19 Jan 2026 17:20:55 +0000
Message-ID: <481699.patch.e93eb9b67802@nixpkgs.nixlore.dev>
In-Reply-To: <481699@nixpkgs.nixlore.dev>
References: <481699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481699/commits/e93eb9b6780299e13441235c2b9d24792b006f76
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feishin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index ad5a61e44302..2b20f13465f0 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -12,6 +12,7 @@
   darwin,
   copyDesktopItems,
   makeDesktopItem,
+  nix-update-script,
 }:
 let
   pname = "feishin";
@@ -147,6 +148,8 @@ buildNpmPackage {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Full-featured Jellyfin, Navidrome, and OpenSubsonic Compatible Music Player";
     homepage = "https://github.com/jeffvli/feishin";
