From: "Pim Snel" <post@pimsnel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] use library method to create executable path
Date: Mon, 03 Nov 2025 19:57:05 +0000
Message-ID: <458221.patch.7194b7c222d5@nixpkgs.nixlore.dev>
In-Reply-To: <458221@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221/commits/7194b7c222d50715ecb1e42ca7cfcdf4880e283e
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/web-apps/documenso.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
index d5644c16afb9..68e2f7c24327 100644
--- a/nixos/modules/services/web-apps/documenso.nix
+++ b/nixos/modules/services/web-apps/documenso.nix
@@ -165,7 +165,7 @@ in
           serviceConfig = {
             DynamicUser = true;
             User = cfg.database.user;
-            ExecStart = "${cfg.package}/bin/documenso";
+            ExecStart = lib.getExe cfg.package;
             Restart = "always";
           }
           // lib.optionalAttrs (cfg.environmentFile != null) { EnvironmentFile = cfg.environmentFile; };
