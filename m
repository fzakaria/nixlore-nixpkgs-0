From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/phosh: set services.displayManager.enable
Date: Tue, 11 Aug 2026 10:36:42 +0000
Message-ID: <551436.patch.73d8a2f55d70@nixpkgs.nixlore.dev>
In-Reply-To: <551436@nixpkgs.nixlore.dev>
References: <551436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551436/commits/73d8a2f55d705de618e0a759ba8d696f4c026144
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/phosh.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
index 36d8a6331807..3a76f92c91e8 100644
--- a/nixos/modules/services/x11/desktop-managers/phosh.nix
+++ b/nixos/modules/services/x11/desktop-managers/phosh.nix
@@ -168,6 +168,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    services.displayManager.enable = true;
     # Inspired by https://gitlab.gnome.org/World/Phosh/phosh/-/blob/main/data/phosh.service
     # Parts taken from nixos/modules/services/wayland/cage.nix
     systemd.services.phosh = {
