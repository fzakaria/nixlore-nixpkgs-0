From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: enable bluetooth when using any bluetooth component
Date: Tue, 01 Dec 2026 18:05:23 +0000
Message-ID: <596205.patch.a49d1301ed8a@nixpkgs.nixlore.dev>
In-Reply-To: <596205@nixpkgs.nixlore.dev>
References: <596205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596205/commits/a49d1301ed8a9f45dd0777ab08f8f41c3e47f429
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 173d50b76c66..96328fc7ddf7 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -855,6 +855,8 @@ in
       optionals (useComponent "homekit") [ 5353 ]
     );
 
+    hardware.bluetooth.enable = mkIf (any useComponent componentsUsingBluetooth) true;
+
     # symlink the configuration to /etc/home-assistant
     environment.etc = mkMerge [
       (mkIf (cfg.config != null && !cfg.configWritable) {
