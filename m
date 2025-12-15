From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] betterdiscord-installer: add update script
Date: Mon, 15 Dec 2025 13:11:16 +0000
Message-ID: <471021.patch.0784da9f2faa@nixpkgs.nixlore.dev>
In-Reply-To: <471021@nixpkgs.nixlore.dev>
References: <471021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471021/commits/0784da9f2faab84c5dad5911fb881a8e720601a5
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterdiscord-installer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/be/betterdiscord-installer/package.nix b/pkgs/by-name/be/betterdiscord-installer/package.nix
index f982c22151b0..72137a628372 100644
--- a/pkgs/by-name/be/betterdiscord-installer/package.nix
+++ b/pkgs/by-name/be/betterdiscord-installer/package.nix
@@ -2,6 +2,7 @@
   appimageTools,
   lib,
   fetchurl,
+  nix-update-script,
 }:
 let
   pname = "betterdiscord-installer";
@@ -24,6 +25,8 @@ appimageTools.wrapType2 {
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Installer for BetterDiscord";
     homepage = "https://betterdiscord.app";
