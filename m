From: "Sveske-Juice" <carl.benjamin.dreyer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jackett: option for ServerConfig.json
Date: Mon, 28 Jul 2025 14:16:43 +0000
Message-ID: <429104.patch.a002cc71f181@nixpkgs.nixlore.dev>
In-Reply-To: <429104@nixpkgs.nixlore.dev>
References: <429104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429104/commits/a002cc71f18181b8e955335e21c7ce871488e8bc
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/jackett.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
index fc309d393c53..dbecd4df678a 100644
--- a/nixos/modules/services/misc/jackett.nix
+++ b/nixos/modules/services/misc/jackett.nix
@@ -45,6 +45,12 @@ in
         description = "Group under which Jackett runs.";
       };
 
+      serverConfig = lib.mkOption {
+        type = lib.types.attrs;
+        default = { };
+        description = "The ServerConfig.json to provide to Jackett";
+      };
+
       package = lib.mkPackageOption pkgs "jackett" { };
     };
   };
@@ -58,6 +64,18 @@ in
       description = "Jackett";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
+      preStart = # bash
+        ''
+          set -euo pipefail
+          umask 077 # ServerConfig.json should be 700
+
+          config_file="${cfg.dataDir}/ServerConfig.json"
+          generated="{}"
+          [ -f "$config_file" ] && generated=$(cat "$config_file")
+
+          nixcfg='${builtins.toJSON cfg.serverConfig}'
+          echo "$generated" | ${pkgs.jq}/bin/jq --argjson nix "$nixcfg" ' . * $nix' > '${cfg.dataDir}/ServerConfig.json'
+        '';
 
       serviceConfig = {
         Type = "simple";
