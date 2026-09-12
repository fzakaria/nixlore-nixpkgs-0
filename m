From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/wusel: add thin user-service module
Date: Sat, 12 Sep 2026 04:36:00 +0000
Message-ID: <562467.patch.ff5bb2eeaafa@nixpkgs.nixlore.dev>
In-Reply-To: <562467@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467/commits/ff5bb2eeaafa8f004b35f5bcfb7540f6b595230a
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/desktops/wusel.nix | 55 +++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 nixos/modules/services/desktops/wusel.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b29a426cf834..39e1f3241bb8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -623,6 +623,7 @@
   ./services/desktops/telepathy.nix
   ./services/desktops/tumbler.nix
   ./services/desktops/wlock.nix
+  ./services/desktops/wusel.nix
   ./services/desktops/zeitgeist.nix
   ./services/development/athens.nix
   ./services/development/blackfire.nix
diff --git a/nixos/modules/services/desktops/wusel.nix b/nixos/modules/services/desktops/wusel.nix
new file mode 100644
index 000000000000..e258f11d0252
--- /dev/null
+++ b/nixos/modules/services/desktops/wusel.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.wusel;
+in
+{
+  meta.maintainers = with lib.maintainers; [ ser ];
+
+  options.services.wusel = {
+    enable = lib.mkEnableOption "Wusel — virtual Nextcloud filesystem (user services)";
+    package = lib.mkPackageOption pkgs "wusel" { };
+    accounts = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ "default" ];
+      example = lib.literalExpression ''[ "default" "work" ]'';
+      description = ''
+        Account names to mount a Wusel instance for. Each becomes one
+        `wusel-<name>.service` unit under the user manager, identical in
+        shape to the upstream `wusel@<name>.service` template. The account
+        must exist in `wusel accounts` (typically created with
+        `wusel login --account <name> https://cloud.example.org`) before
+        the unit will mount successfully.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # One user-service instance per entry in `accounts`. Mirrors the
+    # upstream `wusel@<account>.service` template: `mount --account %i`,
+    # `Restart=on-failure`, `WantedBy=default.target` — and the same
+    # caveat about no sandboxing directives (fusermount3 needs setuid).
+    systemd.user.services =
+      let
+        mkInstance = account: {
+          name = "wusel-${account}";
+          value = {
+            description = "Wusel — virtual Nextcloud filesystem (${account})";
+            wantedBy = [ "default.target" ];
+            serviceConfig = {
+              ExecStart = "${lib.getExe cfg.package} mount --account ${account}";
+              Restart = "on-failure";
+              RestartSec = "5";
+            };
+          };
+        };
+      in
+      lib.listToAttrs (map mkInstance cfg.accounts);
+  };
+}
\ No newline at end of file
