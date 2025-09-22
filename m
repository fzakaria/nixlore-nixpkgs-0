From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/75] nixos/nix-flakes: filterAttrs -> removeAttrs
Date: Mon, 22 Sep 2025 23:31:57 +0000
Message-ID: <445357.patch.aa652517dc57@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/aa652517dc5774edb4e2e62bf0ceb21805537951
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-flakes.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
index 1a7b2724b486..4a864ab75e2b 100644
--- a/nixos/modules/config/nix-flakes.nix
+++ b/nixos/modules/config/nix-flakes.nix
@@ -8,12 +8,12 @@
 { config, lib, ... }:
 let
   inherit (lib)
-    filterAttrs
     literalExpression
     mapAttrsToList
     mkDefault
     mkIf
     mkOption
+    removeAttrs
     types
     ;
 
@@ -98,7 +98,11 @@ in
                       type = "path";
                       path = config.flake.outPath;
                     }
-                    // filterAttrs (n: _: n == "lastModified" || n == "rev" || n == "narHash") config.flake
+                    // removeAttrs config.flake [
+                      "lastModified"
+                      "rev"
+                      "narHash"
+                    ]
                   )
                 );
               };
