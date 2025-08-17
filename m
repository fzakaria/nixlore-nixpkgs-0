From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wayland/wayland-session: enable wlrobs
Date: Sun, 17 Aug 2025 06:24:18 +0000
Message-ID: <434391.patch.a687bc8c0c5b@nixpkgs.nixlore.dev>
In-Reply-To: <434391@nixpkgs.nixlore.dev>
References: <434391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434391/commits/a687bc8c0c5ba4269af8222197f9560dc13e76d7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/wayland-session.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
index 096a98a402cb..591759ce6268 100644
--- a/nixos/modules/programs/wayland/wayland-session.nix
+++ b/nixos/modules/programs/wayland/wayland-session.nix
@@ -15,6 +15,7 @@
   programs = {
     dconf.enable = lib.mkDefault true;
     xwayland.enable = lib.mkIf enableXWayland (lib.mkDefault true);
+    obs-studio.plugins = lib.mkAfter (with pkgs.obs-studio-plugins; [ wlrobs ]);
   };
 
   services.graphical-desktop.enable = true;
