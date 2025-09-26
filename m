From: "Jeremy Stucki" <dev@jeremystucki.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/factorio: add extraArgs option
Date: Fri, 26 Sep 2025 20:11:04 +0000
Message-ID: <446440.patch.6b3460f0b10f@nixpkgs.nixlore.dev>
In-Reply-To: <446440@nixpkgs.nixlore.dev>
References: <446440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446440/commits/6b3460f0b10f00b64ebaf9227ded719654771145
X-GitHub-Login: jeremystucki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 43eda28c095e..5412a7a53f9b 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -296,6 +296,15 @@ in
           Autosaving on connected Windows clients will be disabled regardless of autosave_only_on_server option.
         '';
       };
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [
+          "--rcon-bind=localhost:27015"
+          "--rcon-password=..."
+        ];
+        description = "Extra command line arguments.";
+      };
     };
   };
 
@@ -340,6 +349,7 @@ in
           (playerListOption "server-adminlist" cfg.admins)
           (playerListOption "server-whitelist" cfg.allowedPlayers)
           (lib.optionalString (cfg.allowedPlayers != [ ]) "--use-server-whitelist")
+          cfg.extraArgs
         ];
 
         # Sandboxing
