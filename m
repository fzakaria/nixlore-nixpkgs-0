From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spotifyd: remove deprecated `.config` option
Date: Fri, 19 Dec 2025 17:18:28 +0000
Message-ID: <472454.patch.7551ac278d97@nixpkgs.nixlore.dev>
In-Reply-To: <472454@nixpkgs.nixlore.dev>
References: <472454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472454/commits/7551ac278d97b6f816783d7f9b89b85dea2de622
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 ++
 nixos/modules/services/audio/spotifyd.nix     | 35 +++++--------------
 2 files changed, 11 insertions(+), 26 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index fc7801aa0c1c..d59eb4ca0150 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -55,6 +55,8 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
 
 - The Bash implementation of the `nixos-rebuild` program is removed. All switchable systems now use the Python rewrite. Any prior usage of `system.rebuild.enableNg` must now be removed. If you have any outstanding issues with the new implementation, please open an issue on GitHub.
 
+- `services.spotifyd.config` has been removed after deprecation, use the TOML typed `services.spotifyd.settings` instead.
+
 - `services.angrr` now uses TOML for configuration. Define policies with `services.angrr.settings` (generate TOML file) or point to a file using `services.angrr.configFile`. The legacy options `services.angrr.period`, `services.angrr.ownedOnly`, and `services.angrr.removeRoot` have been removed. See `man 5 angrr` and the description of `services.angrr.settings` options for examples and details.
 
 - `services.pingvin-share` has been removed as the `pingvin-share.backend` package was broken and the project was archived upstream.
diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 2264d7c39c6b..bd7615a34961 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -7,31 +7,21 @@
 let
   cfg = config.services.spotifyd;
   toml = pkgs.formats.toml { };
-  warnConfig =
-    if cfg.config != "" then
-      lib.trace "Using the stringly typed .config attribute is discouraged. Use the TOML typed .settings attribute instead."
-    else
-      lib.id;
-  spotifydConf =
-    if cfg.settings != { } then
-      toml.generate "spotify.conf" cfg.settings
-    else
-      warnConfig (pkgs.writeText "spotifyd.conf" cfg.config);
+  spotifydConf = toml.generate "spotify.conf" cfg.settings;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "spotifyd"
+      "config"
+    ] "Use the TOML typed `services.spotifyd.settings` instead.")
+  ];
+
   options = {
     services.spotifyd = {
       enable = lib.mkEnableOption "spotifyd, a Spotify playing daemon";
 
-      config = lib.mkOption {
-        default = "";
-        type = lib.types.lines;
-        description = ''
-          (Deprecated) Configuration for Spotifyd. For syntax and directives, see
-          <https://docs.spotifyd.rs/configuration/index.html#config-file>.
-        '';
-      };
-
       settings = lib.mkOption {
         default = { };
         type = toml.type;
@@ -47,13 +37,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = cfg.config == "" || cfg.settings == { };
-        message = "At most one of the .config attribute and the .settings attribute may be set";
-      }
-    ];
-
     systemd.services.spotifyd = {
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
