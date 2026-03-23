From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/navidrome: dont change permissions on MusicFolder
Date: Mon, 23 Mar 2026 08:25:49 +0000
Message-ID: <502478.patch.d9a826289d7a@nixpkgs.nixlore.dev>
In-Reply-To: <502478@nixpkgs.nixlore.dev>
References: <502478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502478/commits/d9a826289d7ab8a25c358ad6def3a5d743b326dc
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/navidrome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 8fa7e6dc3db5..b7ebf94b5c79 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -102,7 +102,7 @@ in
             mode = "700";
             inherit (cfg) user group;
           };
-          "${cfg.settings.MusicFolder or (WorkingDirectory + "/music")}"."d" = {
+          "${WorkingDirectory}/music"."d" = {
             mode = ":700";
             user = ":${cfg.user}";
             group = ":${cfg.group}";
