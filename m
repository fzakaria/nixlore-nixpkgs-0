From: "nwright" <nathanwrightbusiness@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sanoid: write config to standard location
Date: Tue, 23 Jun 2026 22:37:23 +0000
Message-ID: <534756.patch.8f0f15a2cd38@nixpkgs.nixlore.dev>
In-Reply-To: <534756@nixpkgs.nixlore.dev>
References: <534756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534756/commits/8f0f15a2cd385cecdbfc083cdb81bf769e1f6275
X-GitHub-Login: NateWright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/sanoid.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index b8b64075b1d5..ff033e0e2a94 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -275,7 +275,7 @@ in
             "${cfg.package}/bin/sanoid"
             "--cron"
             "--configdir"
-            (pkgs.writeTextDir "sanoid.conf" configFile)
+            "/etc/sanoid"
           ]
           ++ cfg.extraArgs
         );
@@ -290,6 +290,8 @@ in
       after = [ "zfs.target" ];
       startAt = cfg.interval;
     };
+
+    environment.etc."sanoid/sanoid.conf".text = configFile;
   };
 
   meta.maintainers = with lib.maintainers; [ lopsided98 ];
