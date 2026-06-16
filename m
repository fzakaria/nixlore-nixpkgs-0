From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/xdg/autostart: actually disable generation of autostart units"
Date: Tue, 16 Jun 2026 03:47:52 +0000
Message-ID: <532178.patch.75730cd6eb8b@nixpkgs.nixlore.dev>
In-Reply-To: <532178@nixpkgs.nixlore.dev>
References: <532178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532178/commits/75730cd6eb8bb4991226f4b8aeb031c0c626d7d7
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/autostart.nix | 36 +++++++++-----------------
 1 file changed, 12 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
index 46c90ae1793a..8310c377d43b 100644
--- a/nixos/modules/config/xdg/autostart.nix
+++ b/nixos/modules/config/xdg/autostart.nix
@@ -4,33 +4,21 @@
     teams = [ lib.teams.freedesktop ];
   };
 
-  options.xdg.autostart = {
-    enable =
-      lib.mkEnableOption "auto-starting of desktop applications according to the [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/latest)."
-      // lib.mkOption {
-        default = true;
-      };
-    install =
-      lib.mkEnableOption ''
-        install desktop files following the [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/latest) into `/etc/xdg/autostart/`.
-
-        These are handled by your desktop environment or [`systemd-xdg-autostart-generator`](https://www.freedesktop.org/software/systemd/man/latest/systemd-xdg-autostart-generator.html).
-      ''
-      // lib.mkOption {
-        default = true;
-      };
+  options = {
+    xdg.autostart.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to install files to support the
+        [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/latest).
+      '';
+    };
   };
 
-  config = {
-    # FIXME this does not actually work because "/etc/xdg" is linked
-    # unconditionally in `nixos/modules/config/system-path.nix`
-    environment.pathsToLink = lib.mkIf config.xdg.autostart.install [
+  config = lib.mkIf config.xdg.autostart.enable {
+    environment.pathsToLink = [
       "/etc/xdg/autostart"
     ];
-
-    # On by default
-    systemd.user.generators.systemd-xdg-autostart-generator = lib.mkIf (!config.xdg.autostart.enable) (
-      lib.mkDefault "/dev/null"
-    );
   };
+
 }
