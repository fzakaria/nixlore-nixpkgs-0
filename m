From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/warpgate: add `settings.sso_providers.disable_local_logout`
Date: Wed, 28 Oct 2026 02:20:35 +0000
Message-ID: <579895.patch.363d6aa596bf@nixpkgs.nixlore.dev>
In-Reply-To: <579895@nixpkgs.nixlore.dev>
References: <579895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579895/commits/363d6aa596bf3a390f9740463fccd5991b660173
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/warpgate.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
index 1ddcb2cf9ff5..3fe3c1c7450b 100644
--- a/nixos/modules/services/security/warpgate.nix
+++ b/nixos/modules/services/security/warpgate.nix
@@ -110,6 +110,13 @@ in
                       "_"
                     ];
                   };
+                  disable_local_logout = mkOption {
+                    description = ''
+                      Disables "log out from Warpgate" functionality when the provider supports single logout.
+                    '';
+                    default = false;
+                    type = bool;
+                  };
                 };
               });
               example = literalExpression ''
