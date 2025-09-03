From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hedgedoc: fix eval
Date: Wed, 03 Sep 2025 08:28:55 +0000
Message-ID: <439781.patch.3a6b82b8f5b5@nixpkgs.nixlore.dev>
In-Reply-To: <439781@nixpkgs.nixlore.dev>
References: <439781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439781/commits/3a6b82b8f5b5864aadfd98b9350d5bd94e9b94e9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/hedgedoc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index 51ff2d13de25..90cb958533ed 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -262,7 +262,7 @@ in
         viewPath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/views";
       };
 
-      nginx = lib.mkIf cfg.configureNginx.enable {
+      nginx = lib.mkIf cfg.configureNginx {
         enable = true;
         upstreams.hedgedoc.servers."unix:${config.services.hedgedoc.settings.path}" = { };
         virtualHosts."${cfg.settings.domain}" = {
