From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/xdg/autostart: actually disable generation of autostart units"
Date: Fri, 19 Jun 2026 20:19:27 +0000
Message-ID: <533416.patch.b1ca00d7e535@nixpkgs.nixlore.dev>
In-Reply-To: <533416@nixpkgs.nixlore.dev>
References: <533416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533416/commits/b1ca00d7e535eebdfe8850b248a29f6dd2aebf91
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/autostart.nix | 33 +++++++++-----------------
 1 file changed, 11 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
index 46c90ae1793a..880fbb87683f 100644
--- a/nixos/modules/config/xdg/autostart.nix
+++ b/nixos/modules/config/xdg/autostart.nix
@@ -4,33 +4,22 @@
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
+  config = lib.mkIf config.xdg.autostart.enable {
     # FIXME this does not actually work because "/etc/xdg" is linked
     # unconditionally in `nixos/modules/config/system-path.nix`
-    environment.pathsToLink = lib.mkIf config.xdg.autostart.install [
+    environment.pathsToLink = [
       "/etc/xdg/autostart"
     ];
-
-    # On by default
-    systemd.user.generators.systemd-xdg-autostart-generator = lib.mkIf (!config.xdg.autostart.enable) (
-      lib.mkDefault "/dev/null"
-    );
   };
 }
