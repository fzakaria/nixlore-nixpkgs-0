From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prowlarr: drop tmpfiles rule
Date: Sat, 24 Oct 2026 06:55:31 +0000
Message-ID: <578186.patch.9d27868a3563@nixpkgs.nixlore.dev>
In-Reply-To: <578186@nixpkgs.nixlore.dev>
References: <578186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578186/commits/9d27868a3563139d0c331611df20d4d86644f304
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/servarr/prowlarr.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
index f27a5e32d638..a68579399aaf 100644
--- a/nixos/modules/services/misc/servarr/prowlarr.nix
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -60,12 +60,6 @@ in
         unitConfig.RequiresMountsFor = [ cfg.dataDir ];
       };
 
-      tmpfiles.settings."10-prowlarr".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
-        user = "root";
-        group = "root";
-        mode = "0700";
-      };
-
       mounts = lib.optional isCustomDataDir {
         what = cfg.dataDir;
         where = "/var/lib/private/prowlarr";
