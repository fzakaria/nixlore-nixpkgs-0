From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/orca: Be careful about setting the display-manager path
Date: Thu, 21 Aug 2025 19:48:18 +0000
Message-ID: <435649.patch.fbecc923cc5c@nixpkgs.nixlore.dev>
In-Reply-To: <435649@nixpkgs.nixlore.dev>
References: <435649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435649/commits/fbecc923cc5c93278cbb2dbd1b8761a55b153118
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this `mkIf`, it was accidentally disabling
`getty@tty1.service` on non-display-manager systems.
---
 nixos/modules/services/accessibility/orca.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
index e624ffa23a33..3fe205498bfe 100644
--- a/nixos/modules/services/accessibility/orca.nix
+++ b/nixos/modules/services/accessibility/orca.nix
@@ -20,7 +20,9 @@ in
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    systemd.services.display-manager.path = [ cfg.package ];
+    systemd.services.display-manager = lib.mkIf config.services.displayManager.enable {
+      path = [ cfg.package ];
+    };
     services.speechd.enable = true;
   };
 }
