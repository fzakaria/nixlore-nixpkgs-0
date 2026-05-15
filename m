From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/warpgate: drop `settings.config_provider`
Date: Fri, 15 May 2026 11:10:54 +0000
Message-ID: <520399.patch.e73f02399620@nixpkgs.nixlore.dev>
In-Reply-To: <520399@nixpkgs.nixlore.dev>
References: <520399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520399/commits/e73f0239962028d3685c2079d53a4d5aae6901c1
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it ceased to exist since 0.14.0

(cherry picked from commit 174c6333d15e8179dc6b65e257cdc414afcdbb1c)
---
 nixos/modules/services/security/warpgate.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
index 7d6f2ca2596c..a9fb7ed438f6 100644
--- a/nixos/modules/services/security/warpgate.nix
+++ b/nixos/modules/services/security/warpgate.nix
@@ -305,17 +305,6 @@ in
                 type = nullOr str;
               };
             };
-            config_provider = mkOption {
-              description = ''
-                Source of truth of users.
-                DO NOT change this, Warpgate only implemented database provider.
-              '';
-              default = "database";
-              type = enum [
-                "file"
-                "database"
-              ];
-            };
           };
         };
         default = { };
@@ -380,6 +369,10 @@ in
           assertion = !((cfg.databaseUrlFile == null) && (cfg.settings.database_url == null));
           message = "Either databaseUrlFile or settings.database_url must be set; Set the other to null.";
         }
+        {
+          assertion = !(lib.hasAttr "config_provider" cfg.settings);
+          message = "`services.warpgate.settings.config_provider` is a legacy option that has been removed since 0.14.0. Please do not set this option.";
+        }
       ];
 
       environment.systemPackages = [ cfg.package ];
