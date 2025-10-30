From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] nixos/mpd: allow any URI schema in music_directory
Date: Thu, 30 Oct 2025 13:12:56 +0000
Message-ID: <456989.patch.eff6e4f42c93@nixpkgs.nixlore.dev>
In-Reply-To: <456989@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989/commits/eff6e4f42c9397b227fc2a5be7c3088e1cbeee65
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many more URI schemas possible, and it depends on storage
plugins activated etc.
---
 nixos/modules/services/audio/mpd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 04941fefa1eb..2f1012ae3d85 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -104,11 +104,11 @@ in
       };
 
       music_directory = lib.mkOption {
-        type = with lib.types; either path (strMatching "(http|https|nfs|smb)://.+");
+        type = with lib.types; either path (strMatching "([a-z]+)://.+");
         default = "${cfg.dataDir}/music";
         defaultText = lib.literalExpression ''"''${dataDir}/music"'';
         description = ''
-          The directory or NFS/SMB network share where MPD reads music from. If left
+          The directory or URI where MPD reads music from. If left
           as the default value this directory will automatically be created before
           the MPD server starts, otherwise the sysadmin is responsible for ensuring
           the directory exists with appropriate ownership and permissions.
