From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/ioquake3: init
Date: Fri, 24 Jul 2026 10:24:17 +0000
Message-ID: <545191.patch.9d10ab0081c7@nixpkgs.nixlore.dev>
In-Reply-To: <545191@nixpkgs.nixlore.dev>
References: <545191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545191/commits/9d10ab0081c71d0b1280b310387fb586c7237f73
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/ioquake3.nix           | 79 +++++++++++++++++++
 3 files changed, 82 insertions(+)
 create mode 100644 nixos/modules/programs/ioquake3.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 9aeec853c539..01e4fccf134c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -56,6 +56,8 @@
 
 - [Unpackerr](https://unpackerr.zip), extracts downloads for Radarr, Sonarr, Lidarr, Readarr, and/or a Watch folder. Available as [services.unpackerr](#opt-services.unpackerr.enable).
 
+- [ioquake3](https://ioquake3.org), a open-source port of the 3D action shooter Quake 3 Arena. Available as [programs.ioquake3](#opt-programs.ioquake3.enable).
+
 - [Matrix Authentication Service](https://github.com/element-hq/matrix-authentication-service) is an OAuth2.0 and OpenID Connect provider for Matrix homeservers (such as Synapse). It replaces standard password authentication with modern OpenID Connect flows, and can delegate authentication to upstream OIDC providers. Available as [services.matrix-authentication-service](#opt-services.matrix-authentication-service.enable).
 
 - [stash-clipboard](https://github.com/NotAShelf/stash), a Wayland clipboard "manager" with fast persistent history and multi-media support. Available as [services.stash-clipboard](#opt-services.stash-clipboard.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d02c711b11bd..f3598a51f866 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -247,6 +247,7 @@
   ./programs/iftop.nix
   ./programs/iio-hyprland.nix
   ./programs/immersed.nix
+  ./programs/ioquake3.nix
   ./programs/iotop.nix
   ./programs/jai-jail.nix
   ./programs/java.nix
diff --git a/nixos/modules/programs/ioquake3.nix b/nixos/modules/programs/ioquake3.nix
new file mode 100644
index 000000000000..1f35d8270c6f
--- /dev/null
+++ b/nixos/modules/programs/ioquake3.nix
@@ -0,0 +1,79 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.ioquake3;
+
+  toIoquake3Value = value: if lib.isBool value then (if value then "1" else "0") else toString value;
+
+  # Quake 3 is unable to read or execute long config files from the Nix store,
+  # therefore we link it to /etc
+  fsBasepath = "/etc/xdg/ioquake3";
+
+  toIoquake3Config =
+    settings:
+    lib.concatStrings (
+      lib.mapAttrsToList (name: value: ''seta ${name} "${toIoquake3Value value}"'' + "\n") settings
+    );
+
+  configFile = pkgs.writeText "ioquake3-settings.cfg" (toIoquake3Config cfg.settings);
+
+  ioquake3Wrapped = pkgs.symlinkJoin {
+    name = "ioquake3-wrapped";
+    paths = [ cfg.package ];
+    nativeBuildInputs = [ pkgs.makeWrapper ];
+    postBuild = ''
+      wrapProgram "$out/bin/ioquake3" --add-flags  "+set fs_basepath ${fsBasepath} +exec settings.cfg"
+    '';
+  };
+in
+{
+  options.programs.ioquake3 = {
+    enable = lib.mkEnableOption "ioquake3, an enhanced, cross-platform, open source engine for id Software's Quake 3";
+
+    package = lib.mkPackageOption pkgs "ioquake3" { };
+
+    settings = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.oneOf [
+          lib.types.str
+          lib.types.int
+          lib.types.float
+          lib.types.bool
+        ]
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          name = "Player";
+          sensitivity = 5;
+          r_fullscreen = true;
+          cl_maxfps = 125;
+        }
+      '';
+      description = ''
+        ioquake3 configuration, written out as a cfg file that is loaded on
+        startup via `+exec`. Keys are cvar names, values are the cvar
+        values.
+
+        See <https://ioquake3.org/help/players-guide/> for some available
+        configuration options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      systemPackages = [ ioquake3Wrapped ];
+      etc."xdg/ioquake3/baseq3/settings.cfg".source = configFile;
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ onny ];
+  };
+}
