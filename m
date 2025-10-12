From: "vzeller" <Valentin.Zeller@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mautrix-whatsapp: fix config format from JSON to YAML
Date: Sun, 12 Oct 2025 18:19:05 +0000
Message-ID: <451421.patch.4691818de106@nixpkgs.nixlore.dev>
In-Reply-To: <451421@nixpkgs.nixlore.dev>
References: <451421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451421/commits/4691818de106389c1986064a8fd83e97100101ce
X-GitHub-Login: vzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mautrix-whatsapp bridge expects YAML format but the module was
generating JSON, causing 'Legacy bridge config detected' errors.

This changes the settingsFormat from pkgs.formats.json to
pkgs.formats.yaml to match the bridge's expected format.
---
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index c1e6c83c5ebf..b5acc83908f3 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -10,7 +10,7 @@ let
   registrationFile = "${dataDir}/whatsapp-registration.yaml";
   settingsFile = "${dataDir}/config.yaml";
   settingsFileUnsubstituted = settingsFormat.generate "mautrix-whatsapp-config-unsubstituted.json" cfg.settings;
-  settingsFormat = pkgs.formats.json { };
+  settingsFormat = pkgs.formats.yaml { };
   appservicePort = 29318;
 
   # to be used with a list of lib.mkIf values
