From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drupal: fix settings file permissions
Date: Mon, 23 Nov 2026 05:52:14 +0000
Message-ID: <591980.patch.7cef5ebe31c2@nixpkgs.nixlore.dev>
In-Reply-To: <591980@nixpkgs.nixlore.dev>
References: <591980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591980/commits/7cef5ebe31c2c15818860c44156e14391c6e94e1
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/drupal.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index 7a70543ca4c7..531e5be0f26d 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -202,6 +202,8 @@ let
         if [ ! -f "$settings_file" ]; then
           default_settings_file="${cfg.stateDir}/sites/default/default.settings.php";
           cp "$default_settings_file" "$settings_file"
+          # See: https://www.drupal.org/docs/administering-a-drupal-site/security-in-drupal/securing-file-permissions-and-ownership#special-considerations-for-settings-php
+          chmod 0644 "$settings_file"
         fi
 
         if ! grep -qF "require dirname(__FILE__) . '/settings.nixos-${hostName}.php';" ${cfg.stateDir}/sites/default/settings.php; then
