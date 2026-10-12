From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/linkding: use uwsgi from package
Date: Mon, 12 Oct 2026 13:13:06 +0000
Message-ID: <573191.patch.ab82f656688b@nixpkgs.nixlore.dev>
In-Reply-To: <573191@nixpkgs.nixlore.dev>
References: <573191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573191/commits/ab82f656688b310fbbcb6f5f183241f2dba13b0a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents a possible runtime crash when cfg.package is overridden
---
 nixos/modules/services/web-apps/linkding.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
index 817a1bd7920d..e3a067e53036 100644
--- a/nixos/modules/services/web-apps/linkding.nix
+++ b/nixos/modules/services/web-apps/linkding.nix
@@ -374,7 +374,7 @@ in
         startLimitIntervalSec = 60;
         serviceConfig = commonServiceConfig // {
           Type = "exec";
-          ExecStart = "${lib.getExe pkgs.uwsgi} --ini ${uwsgiIni}";
+          ExecStart = "${lib.getExe pkg.passthru.uwsgiWithPython} --ini ${uwsgiIni}";
           Restart = "on-failure";
         };
       };
