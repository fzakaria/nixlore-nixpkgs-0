From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: enable bluetooth when using any bluetooth component
Date: Wed, 02 Dec 2026 14:56:46 +0000
Message-ID: <596657.patch.a320974292a0@nixpkgs.nixlore.dev>
In-Reply-To: <596657@nixpkgs.nixlore.dev>
References: <596657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596657/commits/a320974292a08c1b1e1237ac0fa0f456be4b647b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a49d1301ed8a9f45dd0777ab08f8f41c3e47f429)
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
