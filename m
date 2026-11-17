From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/pelican-panel: add plugin composer command to pelican-setup
Date: Tue, 17 Nov 2026 18:30:21 +0000
Message-ID: <589604.patch.47b644400d50@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604/commits/47b644400d50138baf1c787bdcac647455e10901
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index e730e6821350..ddef2fbd2c31 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -105,6 +105,7 @@ let
     chmod -R o+rX "$WWW/public"
     chown -R pelican:pelican "$STATE"
 
+    ${getExe artisan} p:plugin:composer
     ${getExe artisan} migrate --force
     ${getExe artisan} filament:optimize
   '';
