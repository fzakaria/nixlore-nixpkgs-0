From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: remove pulseaudio warning
Date: Wed, 17 Jun 2026 08:50:41 +0000
Message-ID: <532584.patch.97bb9b1eb3d6@nixpkgs.nixlore.dev>
In-Reply-To: <532584@nixpkgs.nixlore.dev>
References: <532584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532584/commits/97bb9b1eb3d6ade0f6097f50a9d06a3f90837491
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/gdm.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index b10c60436919..c6d5c9337e10 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -200,8 +200,6 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    warnings = lib.optional config.services.pulseaudio.enable "Support for Pulseaudio + gdm will be removed in NixOS 26.11";
-
     services.xserver.displayManager.lightdm.enable = false;
 
     users.users = lib.mkMerge [
