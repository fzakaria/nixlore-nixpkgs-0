From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/cpupower-gui: enable polkit
Date: Fri, 21 Aug 2026 11:55:26 +0000
Message-ID: <555034.patch.4fa0e5005b82@nixpkgs.nixlore.dev>
In-Reply-To: <555034@nixpkgs.nixlore.dev>
References: <555034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555034/commits/4fa0e5005b82a86aaefef0ab215c560414aebfda
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The helper checks every D-Bus method against PolicyKit, so without it
nothing works. Enabling it also links the action and rule files the
package ships into the system profile.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 nixos/modules/services/desktops/cpupower-gui.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktops/cpupower-gui.nix b/nixos/modules/services/desktops/cpupower-gui.nix
index 177b16064400..e585ad17d54a 100644
--- a/nixos/modules/services/desktops/cpupower-gui.nix
+++ b/nixos/modules/services/desktops/cpupower-gui.nix
@@ -18,6 +18,9 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
+
+    # The helper authorises every request against PolicyKit; the package ships action and rule files
+    security.polkit.enable = true;
     systemd.user = {
       services.cpupower-gui-user = {
         description = "Apply cpupower-gui config at user login";
