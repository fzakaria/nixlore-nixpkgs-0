From: "Casper V. Kristensen" <casper@vkristensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo: don't set `COOKIE_SECURE=false` by default
Date: Tue, 03 Nov 2026 02:22:39 +0000
Message-ID: <582518.patch.a060433fa22d@nixpkgs.nixlore.dev>
In-Reply-To: <582518@nixpkgs.nixlore.dev>
References: <582518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582518/commits/a060433fa22da81ff815b62755c58603318b422f
X-GitHub-Login: caspervk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the NixOS module was initialised in commit
8d374cebcd8736d19c289e6d1166ab0b7428adc7 on 2023-08-06, Forgejo
defaulted to `COOKIE_SECURE=false`. But since Forgejo commit
8f6d442a04e80f45ab9de0cb63e31f218d349b0e (v1.20) on 2023-09-11, Forgejo
has defaulted to use secure cookies if the `ROOT_URL` is an HTTPS URL.

This default is only applied if `COOKIE_SECURE` is unset. The NixOS
module's default of `false` prevents this.
---
 nixos/modules/services/misc/forgejo.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index a1d01f8db214..5252b16d6099 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -441,17 +441,6 @@ in
                 '';
               };
             };
-
-            session = {
-              COOKIE_SECURE = mkOption {
-                type = types.bool;
-                default = false;
-                description = ''
-                  Marks session cookies as "secure" as a hint for browsers to only send
-                  them via HTTPS. This option is recommend, if Forgejo is being served over HTTPS.
-                '';
-              };
-            };
           };
         };
       };
