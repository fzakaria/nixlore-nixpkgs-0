From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: add `xdg.directories` options
Date: Fri, 08 Aug 2025 22:07:33 +0000
Message-ID: <432111.patch.d2a37af6c736@nixpkgs.nixlore.dev>
In-Reply-To: <432111@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111/commits/d2a37af6c7367645f208d1f9eca8dc3cca43a1e4
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  7 +++
 nixos/modules/config/xdg/directories.nix      | 48 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 56 insertions(+)
 create mode 100644 nixos/modules/config/xdg/directories.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ebcd669f6491..3e79ee1938ac 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Management of `$XDG_*_HOME` environment variables from [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/). Available as [xdg.directories](#opt-xdg.directories.enable).
+
 - Enable [Dux Calendar](#opt-programs.dux-calendar.enable):
 
   ```nix
@@ -355,6 +357,11 @@
 
 - The `extraArgs` and `check` arguments to `nixos/lib/eval-config.nix` (and therefore to `lib.nixosSystem`) have been removed after being deprecated with a warning since 2021. Passing them is now an evaluation error. Instead of `extraArgs`, set `config._module.args`; instead of `check = false`, set `config._module.check = false`. The `extraArgs` attribute on the resulting configuration has been removed as well.
 
+- Setting the newly added `xdg.directories.enable` to `true` (it is `false` by default) will cause `$XDG_CACHE_HOME`, `$XDG_CONFIG_HOME`, `$XDG_DATA_HOME`, and `$XDG_STATE_HOME` environment variables to be set to the values that should be used as a fallback if the variables are not set, as per [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).
+  Theoretically, this should have no effect on compliant applications, but some applications only comply when they see those variables set, and otherwise just spam into the `$HOME` directory.
+  This is wrong, but, hopefully, those applications at least know to *not* ignore their old files/directories in `$HOME` if those already exist.
+  Otherwise, some breakage is going to happen.
+
 - Rustical migrates from `settings.http.host` and `settings.http.port` to `settings.http.bind` to support UNIX domain sockets as well as TCP sockets in one setting.
 
 - The `jetty_11` package has been removed as it reached end of life. Use `jetty_12` instead.
diff --git a/nixos/modules/config/xdg/directories.nix b/nixos/modules/config/xdg/directories.nix
new file mode 100644
index 000000000000..d264d6843778
--- /dev/null
+++ b/nixos/modules/config/xdg/directories.nix
@@ -0,0 +1,48 @@
+{ config, lib, ... }:
+{
+  meta = {
+    maintainers = [ lib.maintainers.sandarukasa ] ++ lib.teams.freedesktop.members;
+  };
+
+  options = {
+    xdg.directories =
+      let
+        mkXdgHome =
+          name: default:
+          lib.mkOption {
+            type = lib.types.str;
+            default = "$HOME/${default}/";
+            description = "Value of `$XDG_${name}_HOME` environment variable";
+          };
+      in
+      {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = ''
+            Whether to define environment variables for some directories from
+            [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).
+            Namely:
+            - `$XDG_CACHE_HOME`
+            - `$XDG_CONFIG_HOME`
+            - `$XDG_DATA_HOME`
+            - `$XDG_STATE_HOME`
+          '';
+        };
+        cache-home = mkXdgHome "CACHE" ".cache";
+        config-home = mkXdgHome "CONFIG" ".config";
+        data-home = mkXdgHome "DATA" ".local/share";
+        state-home = mkXdgHome "STATE" ".local/state";
+      };
+  };
+
+  config = lib.mkIf config.xdg.directories.enable {
+    environment.sessionVariables = {
+      XDG_CACHE_HOME = lib.mkDefault config.xdg.directories.cache-home;
+      XDG_CONFIG_HOME = lib.mkDefault config.xdg.directories.config-home;
+      XDG_DATA_HOME = lib.mkDefault config.xdg.directories.data-home;
+      XDG_STATE_HOME = lib.mkDefault config.xdg.directories.state-home;
+    };
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e2edab7ec4b3..8eca9e85c29e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -40,6 +40,7 @@
   ./config/users-groups.nix
   ./config/vte.nix
   ./config/xdg/autostart.nix
+  ./config/xdg/directories.nix
   ./config/xdg/icons.nix
   ./config/xdg/menus.nix
   ./config/xdg/mime.nix
