From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lldap: use exec for start script
Date: Tue, 21 Oct 2025 11:23:29 +0000
Message-ID: <454173.patch.95625320bff6@nixpkgs.nixlore.dev>
In-Reply-To: <454173@nixpkgs.nixlore.dev>
References: <454173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454173/commits/95625320bff6b09ab0d6d268626444bb9571eb57
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use exec for running lldap itself so that the bash startup script does
not have to linger around.
---
 nixos/modules/services/databases/lldap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index e21deef91f33..1680965573c9 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -224,7 +224,7 @@ in
           fi
         ''
         + ''
-          ${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}
+          exec ${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}
         '';
       serviceConfig = {
         StateDirectory = "lldap";
