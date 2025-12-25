From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/uwsm: set default for waylandCompositors
Date: Thu, 25 Dec 2025 18:21:45 +0000
Message-ID: <474174.patch.d3613b164df4@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174/commits/d3613b164df4222ede2665201ed2cf2114e6d22c
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/uwsm.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 966264a3a0fd..112251143a30 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -107,6 +107,7 @@ in
           binPath = "/run/current-system/sw/bin/sway";
         };
       '';
+      default = { };
     };
   };
 
@@ -123,7 +124,7 @@ in
         services.displayManager.enable = true;
       }
 
-      (lib.mkIf cfg.waylandCompositors != {} {
+      (lib.mkIf (cfg.waylandCompositors != { }) {
         services.displayManager.sessionPackages = lib.mapAttrsToList (
           name: value:
           mk_uwsm_desktop_entry {
