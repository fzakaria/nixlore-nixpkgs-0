From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/librechat: add option for log directory
Date: Sun, 15 Mar 2026 17:38:13 +0000
Message-ID: <500160.patch.955d5ef89df3@nixpkgs.nixlore.dev>
In-Reply-To: <500160@nixpkgs.nixlore.dev>
References: <500160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500160/commits/955d5ef89df316fb67eea023ead4f855cbcbf123
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of Librechat 0.8.2, the log directory can be set through an
environment variable.
---
 nixos/modules/services/web-apps/librechat.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
index 120d6d092268..5118985ae405 100644
--- a/nixos/modules/services/web-apps/librechat.nix
+++ b/nixos/modules/services/web-apps/librechat.nix
@@ -1,10 +1,12 @@
 {
+  options,
   config,
   lib,
   pkgs,
   ...
 }:
 let
+  opt = options.services.librechat;
   cfg = config.services.librechat;
   meiliCfg = config.services.meilisearch;
   format = pkgs.formats.yaml { };
@@ -85,6 +87,12 @@ in
             example = 2309;
             description = "The value that will be passed to the PORT environment variable, telling LibreChat what to listen on.";
           };
+          LIBRECHAT_LOG_DIR = lib.mkOption {
+            type = lib.types.path;
+            default = "${cfg.dataDir}/logs";
+            defaultText = lib.literalExpression ''"''${config.${opt.dataDir}}/logs"'';
+            description = "The directory where logs are written to.";
+          };
         };
       };
       example = {
