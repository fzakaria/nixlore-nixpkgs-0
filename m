From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] nixos/orca: Remove from display-manager path
Date: Sat, 06 Sep 2025 17:35:59 +0000
Message-ID: <440720.patch.f78aead51963@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/f78aead5196395822ba545ad4de8789524c7ed26
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDM no longer includes `orca-autostart.desktop`:
https://github.com/GNOME/gdm/commit/cb0a3d4deb0ba01cf4277621f2b8ccfa527b4af3
---
 nixos/modules/services/accessibility/orca.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
index 8f6420ab1f92..2ae7c4514edd 100644
--- a/nixos/modules/services/accessibility/orca.nix
+++ b/nixos/modules/services/accessibility/orca.nix
@@ -21,9 +21,6 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
-    systemd.services.display-manager = lib.mkIf config.services.displayManager.enable {
-      path = [ cfg.package ];
-    };
     services.speechd.enable = true;
   };
 }
