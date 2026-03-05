From: "Pasha Fistanto" <fistanto@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/syncthing: fix ignorePatterns with folders with white-space in ID
Date: Thu, 05 Mar 2026 13:09:57 +0000
Message-ID: <496885.patch.b627fac814e5@nixpkgs.nixlore.dev>
In-Reply-To: <496885@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885/commits/b627fac814e5e7eaf241e4d64fc45398c5823f0d
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should fix nixosTests.syncthing-folders
---
 nixos/modules/services/networking/syncthing.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 1ceffbf96277..788175256c6c 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -272,7 +272,7 @@ let
                   If it does, write the ignore patterns to the rest API.
                 */
                 + lib.optionalString ((conf_type == "dirs") && (new_cfg.ignorePatterns != null)) ''
-                  curl -d '{"ignore": ${builtins.toJSON new_cfg.ignorePatterns}}' -X POST ${s.ignoreAddress}?folder=${new_cfg.id}
+                  curl -d '{"ignore": ${builtins.toJSON new_cfg.ignorePatterns}}' -X POST ${s.ignoreAddress}?folder=${lib.strings.escapeURL new_cfg.id}
                 ''
               ))
               (lib.concatStringsSep "\n")
