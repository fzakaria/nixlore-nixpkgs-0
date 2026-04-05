From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drupal: only append nixos settings if it hasn't been done yet
Date: Sun, 05 Apr 2026 21:45:33 +0000
Message-ID: <507078.patch.ab126d731189@nixpkgs.nixlore.dev>
In-Reply-To: <507078@nixpkgs.nixlore.dev>
References: <507078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507078/commits/ab126d731189efbbf10c9e18112c066f64bddc32
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/drupal.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index f05005bec0c9..a6fa29cbd351 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -168,8 +168,10 @@ let
           cp "$default_settings_file" "$settings_file"
         fi
 
-        cat < ${appendSettings hostName} >> "$settings_file"
-        chmod 644 "$settings_file"
+        if ! grep -qF "require dirname(__FILE__) . '/settings.nixos-${hostName}.php';" ${cfg.stateDir}/sites/default/settings.php; then
+          echo "Appending NixOS generated settings..."
+          cat < ${appendSettings hostName} >> "$settings_file"
+        fi
 
         # Link the NixOS-managed settings file to the state directory.
         ln -sf ${drupalSettings hostName cfg} ${cfg.stateDir}/sites/default/settings.nixos-${hostName}.php
