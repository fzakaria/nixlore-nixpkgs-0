From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/prowlarr: require mounts for private state directory
Date: Sat, 24 Oct 2026 06:55:32 +0000
Message-ID: <578186.patch.a273ecd1bfd6@nixpkgs.nixlore.dev>
In-Reply-To: <578186@nixpkgs.nixlore.dev>
References: <578186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578186/commits/a273ecd1bfd6ac35aa99e3d24ef7d9b667f69c68
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/servarr/prowlarr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
index a68579399aaf..afe7c227c927 100644
--- a/nixos/modules/services/misc/servarr/prowlarr.nix
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -57,7 +57,7 @@ in
           ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
           Restart = "on-failure";
         };
-        unitConfig.RequiresMountsFor = [ cfg.dataDir ];
+        unitConfig.RequiresMountsFor = [ "/var/lib/private/prowlarr" ];
       };
 
       mounts = lib.optional isCustomDataDir {
