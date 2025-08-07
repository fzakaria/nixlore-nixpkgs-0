From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oxidized: allow for providing config by other means
Date: Thu, 07 Aug 2025 08:28:43 +0000
Message-ID: <431687.patch.f976e535645f@nixpkgs.nixlore.dev>
In-Reply-To: <431687@nixpkgs.nixlore.dev>
References: <431687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431687/commits/f976e535645f0498324316998cb6e775a5cd21c3
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- especially usefull, when secrets are used in configFile
  and `replace-secret` or `scalpel` should be used
---
 nixos/modules/services/admin/oxidized.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
index a00a5d388101..d581f1baa826 100644
--- a/nixos/modules/services/admin/oxidized.nix
+++ b/nixos/modules/services/admin/oxidized.nix
@@ -36,7 +36,7 @@ in
     };
 
     configFile = lib.mkOption {
-      type = lib.types.path;
+      type = lib.types.nullOr lib.types.path;
       example = lib.literalExpression ''
         pkgs.writeText "oxidized-config.yml" '''
           ---
@@ -122,6 +122,8 @@ in
         };
       };
 
+    }
+    // lib.optionalAttrs (cfg.configFile != null) {
       "${cfg.dataDir}/.config/oxidized/config" = {
         "L+" = {
           argument = "${cfg.configFile}";
