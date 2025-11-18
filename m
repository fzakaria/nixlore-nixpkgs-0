From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services/orca: depend on at-spi2
Date: Tue, 18 Nov 2025 08:16:06 +0000
Message-ID: <462819.patch.a9c60710421c@nixpkgs.nixlore.dev>
In-Reply-To: <462819@nixpkgs.nixlore.dev>
References: <462819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462819/commits/a9c60710421c345127d990233266d6ee769467d1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is in fact required for Orca to start.
---
 nixos/modules/services/accessibility/orca.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
index f4b65e4d930d..5c7d31ffcd05 100644
--- a/nixos/modules/services/accessibility/orca.nix
+++ b/nixos/modules/services/accessibility/orca.nix
@@ -22,6 +22,7 @@ in
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
     systemd.user.services.orca.wantedBy = [ "graphical-session.target" ];
+    services.gnome.at-spi2-core.enable = true;
     services.speechd.enable = true;
   };
 }
