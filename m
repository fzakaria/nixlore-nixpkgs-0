From: "Nicolas Dumazet" <nicdumz.commits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prowlarr: fix unit: RequiresMountsFor for data directory
Date: Tue, 31 Mar 2026 20:34:19 +0000
Message-ID: <505453.patch.3f192fbc4002@nixpkgs.nixlore.dev>
In-Reply-To: <505453@nixpkgs.nixlore.dev>
References: <505453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505453/commits/3f192fbc4002c63de5595dd7a9e50c76136ea844
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps correctness for systems which need to mount particular
directories (impermanence, preservation). This option has no effect if
the system does not need to mount directories / if no mountpoints exist
for this directory or its parents.

Signed-off-by: Nicolas Dumazet <nicdumz.commits@gmail.com>
---
 nixos/modules/services/misc/servarr/prowlarr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
index 9682df2b161f..2ab36b5a881e 100644
--- a/nixos/modules/services/misc/servarr/prowlarr.nix
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -57,6 +57,7 @@ in
           ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
           Restart = "on-failure";
         };
+        unitConfig.RequiresMountsFor = [ cfg.dataDir ];
       };
 
       tmpfiles.settings."10-prowlarr".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
