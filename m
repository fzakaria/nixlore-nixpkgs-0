From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/jujutsu: init
Date: Wed, 01 Jul 2026 00:20:53 +0000
Message-ID: <537239.patch.1285f9d7a821@nixpkgs.nixlore.dev>
In-Reply-To: <537239@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239/commits/1285f9d7a821b80c5396079f937dd8eb78ae7e2a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/jujutsu.nix            | 84 +++++++++++++++++++
 3 files changed, 87 insertions(+)
 create mode 100644 nixos/modules/programs/jujutsu.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3fbd21ee4f1d..d98386d697a9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -28,6 +28,8 @@
 
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
 
+- [Jujutsu](https://github.com/jj-vcs/jj), a Git-compatible VCS which focuses on ease-of-use and powerful history rewriting. Available as [programs.jujutsu](#opt-programs.jujutsu.enable).
+
 - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
 
 - [Unpackerr](https://unpackerr.zip), extracts downloads for Radarr, Sonarr, Lidarr, Readarr, and/or a Watch folder. Available as [services.unpackerr](#opt-services.unpackerr.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 692b4462c928..9e16484a60ad 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -248,6 +248,7 @@
   ./programs/jai-jail.nix
   ./programs/java.nix
   ./programs/joycond-cemuhook.nix
+  ./programs/jujutsu.nix
   ./programs/k3b.nix
   ./programs/k40-whisperer.nix
   ./programs/kbdlight.nix
diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
new file mode 100644
index 000000000000..d15c381169de
--- /dev/null
+++ b/nixos/modules/programs/jujutsu.nix
@@ -0,0 +1,84 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.jujutsu;
+  format = pkgs.formats.toml { };
+
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    versionAtLeast
+    ;
+
+  inherit (lib.types)
+    submodule
+    nullOr
+    either
+    str
+    listOf
+    ;
+
+in
+{
+  meta.maintainers = pkgs.jujutsu.meta.maintainers;
+
+  options.programs.jujutsu = {
+    enable = mkEnableOption "`jujutsu`, a powerful Git-compatible VCS";
+
+    settings = mkOption {
+      type = submodule {
+        freeformType = format.type;
+
+        options = {
+          ui.default-command = mkOption {
+            type = nullOr (either str (listOf str));
+            example = [
+              "log"
+              "--reversed"
+            ];
+            description = "The default subcommand to run";
+            default = null;
+          };
+
+          revset-aliases."immutable_heads()" = mkOption {
+            type = nullOr str;
+            example = "builtin_immutable_heads() | ~mine()";
+            description = "The set of commits to consider immutable";
+            default = null;
+          };
+        };
+      };
+
+      default = { };
+      description = ''
+        Generates the system-wide config.toml file. Refer to
+        <https://docs.jj-vcs.dev/latest/config> for details
+        on supported values.
+      '';
+    };
+
+    package = mkPackageOption pkgs "jujutsu" { };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = versionAtLeast "0.43.0" cfg.package.version;
+        message = "jujutsu is too old. The version supplied is ${cfg.package.version}, and support for system-wide configuration was added in 0.43.0";
+      }
+    ];
+
+    environment = {
+      systemPackages = [ cfg.package ];
+
+      etc."jj/config.toml".source = format.generate "jujutsu-config.toml" cfg.settings;
+    };
+  };
+}
