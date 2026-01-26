From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uwsm: don't enable displayManager
Date: Mon, 26 Jan 2026 13:27:46 +0000
Message-ID: <484015.patch.65a8d3d7b679@nixpkgs.nixlore.dev>
In-Reply-To: <484015@nixpkgs.nixlore.dev>
References: <484015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484015/commits/65a8d3d7b679ab1a091146c3dff072f2e92b678c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes no sense, because uwsm is _not_ a display manager,
it's simply a session provider. Enabling this while not enabling
an actual display manager _service_ is basically always wrong,
and especially wrong after #480050.
---
 nixos/modules/programs/wayland/uwsm.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 112251143a30..0debb2d6e9ce 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -120,8 +120,6 @@ in
 
         # UWSM recommends dbus broker for better compatibility
         services.dbus.implementation = "broker";
-
-        services.displayManager.enable = true;
       }
 
       (lib.mkIf (cfg.waylandCompositors != { }) {
