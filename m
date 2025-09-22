From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/console: link `/share` directory for `/etc/kbd`
Date: Mon, 22 Sep 2025 05:34:14 +0000
Message-ID: <445146.patch.1f7b19448986@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146/commits/1f7b194489863b48160317e42e6ea7ea8d748860
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd doesn't follow symlinks inside `/etc/kbd/keymaps`, but it will
follow `/etc/kbd/keymaps` if it's a symlink itself
---
 nixos/modules/config/console.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 571f723a823f..854a02902223 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -28,17 +28,25 @@ let
     ${lib.optionalString (cfg.font != null) "FONT=${cfg.font}"}
   '';
 
+  # NB: systemd doesn't follow symlinks inside `/etc/kbd/keymaps`, but it will
+  # follow `/etc/kbd/keymaps` if it's a symlink itself. So we work around it by
+  # symlinking the top-level directories in `/share`, and removing the symlinks
+  # we don't need. This avoids the files in `/share/*/...` being symlinks.
   consoleEnv =
     kbd:
     pkgs.buildEnv {
       name = "console-env";
       paths = [ kbd ] ++ cfg.packages;
-      pathsToLink = [
-        "/share/consolefonts"
-        "/share/consoletrans"
-        "/share/keymaps"
-        "/share/unimaps"
-      ];
+      pathsToLink = [ "/share" ];
+      postBuild = ''
+        cd "$out/share"
+        for dir in *; do
+          case "$dir" in
+            consolefonts|consoletrans|keymaps|unimaps) ;;
+            *) rm -rf -- "$dir" ;;
+          esac
+        done
+      '';
     };
 in
 
