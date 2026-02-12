From: "diffy" <hello@different-name.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uwsm: remove dependency on services.displayManager
Date: Thu, 12 Feb 2026 15:03:13 +0000
Message-ID: <489812.patch.68278b373918@nixpkgs.nixlore.dev>
In-Reply-To: <489812@nixpkgs.nixlore.dev>
References: <489812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489812/commits/68278b373918d92e358a4c552e944a5419613372
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/uwsm.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 0debb2d6e9ce..6216ba2345a1 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -116,14 +116,17 @@ in
       {
         environment.systemPackages = [ cfg.package ];
         systemd.packages = [ cfg.package ];
-        environment.pathsToLink = [ "/share/uwsm" ];
+        environment.pathsToLink = [
+          "/share/uwsm"
+          "/share/wayland-sessions"
+        ];
 
         # UWSM recommends dbus broker for better compatibility
         services.dbus.implementation = "broker";
       }
 
       (lib.mkIf (cfg.waylandCompositors != { }) {
-        services.displayManager.sessionPackages = lib.mapAttrsToList (
+        environment.systemPackages = lib.mapAttrsToList (
           name: value:
           mk_uwsm_desktop_entry {
             inherit name;
