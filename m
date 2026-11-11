From: "david" <david@glaesle.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/moonraker: fix shellcheck warning in start script
Date: Wed, 11 Nov 2026 14:14:12 +0000
Message-ID: <586738.patch.dcc1c4130cda@nixpkgs.nixlore.dev>
In-Reply-To: <586738@nixpkgs.nixlore.dev>
References: <586738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586738/commits/dcc1c4130cdabbece15a23e7ff792b2408429223
X-GitHub-Login: dav354
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/moonraker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 639f9798a627..2153f969b28d 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -196,7 +196,7 @@ in
           else
             "${unifiedConfigDir}/moonraker-temp.cfg"
         }
-        mkdir -p $(dirname "$config_path")
+        mkdir -p "$(dirname "$config_path")"
         cp /etc/moonraker.cfg "$config_path"
         chmod u+w "$config_path"
         exec ${pkg}/bin/moonraker -d ${cfg.stateDir} -c "$config_path"
