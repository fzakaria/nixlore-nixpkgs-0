From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] nixos/sogo: replace systemd `preStart` with `ExecStartPre` for tmp watcher
Date: Mon, 19 Jan 2026 14:25:56 +0000
Message-ID: <481641.patch.1168ec307c4b@nixpkgs.nixlore.dev>
In-Reply-To: <481641@nixpkgs.nixlore.dev>
References: <481641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481641/commits/1168ec307c4b6327e60004e5e9154af2ad716787
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/sogo.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/sogo.nix b/nixos/modules/services/web-apps/sogo.nix
index f5123abd7443..e268e3ec4a3b 100644
--- a/nixos/modules/services/web-apps/sogo.nix
+++ b/nixos/modules/services/web-apps/sogo.nix
@@ -151,16 +151,15 @@ in
       description = "SOGo tmpwatch";
 
       startAt = [ "hourly" ];
-      script = ''
-        SOGOSPOOL=/var/lib/sogo/spool
-
-        find "$SOGOSPOOL" -type f -user sogo -atime +23 -delete > /dev/null
-        find "$SOGOSPOOL" -mindepth 1 -type d -user sogo -empty -delete > /dev/null
-      '';
 
       serviceConfig = {
         Type = "oneshot";
 
+        ExecStart = [
+          "find /var/lib/sogo/spool -type f -user sogo -atime +23 -delete"
+          "find /var/lib/sogo/spool -mindepth 1 -type d -user sogo -empty -delete"
+        ];
+
         ProtectSystem = "strict";
         ProtectHome = true;
         PrivateTmp = true;
