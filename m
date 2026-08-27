From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gtklock: don't write config if empty
Date: Thu, 27 Aug 2026 01:10:07 +0000
Message-ID: <556882.patch.f73e65153177@nixpkgs.nixlore.dev>
In-Reply-To: <556882@nixpkgs.nixlore.dev>
References: <556882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556882/commits/f73e65153177a7fa4dbbce193ab72b8bb95a5bdf
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/gtklock.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/gtklock.nix b/nixos/modules/programs/wayland/gtklock.nix
index e1162ad99a64..debee91a7475 100644
--- a/nixos/modules/programs/wayland/gtklock.nix
+++ b/nixos/modules/programs/wayland/gtklock.nix
@@ -69,7 +69,9 @@ in
       );
     };
 
-    environment.etc."xdg/gtklock/config.ini".source = configFormat.generate "config.ini" cfg.config;
+    environment.etc."xdg/gtklock/config.ini" = lib.mkIf (cfg.config != { }) {
+      source = configFormat.generate "config.ini" cfg.config;
+    };
 
     environment.systemPackages = [ cfg.package ];
 
