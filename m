From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos.navidrome: introduce manual page
Date: Thu, 24 Sep 2026 13:38:09 +0000
Message-ID: <566514.patch.ecdd7a834688@nixpkgs.nixlore.dev>
In-Reply-To: <566514@nixpkgs.nixlore.dev>
References: <566514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566514/commits/ecdd7a83468809bbe98c935bf31a5ee5586e89da
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07acb491aa2da841d1cad719772ddb18b84bf222)
---
 nixos/doc/manual/redirects.json            | 15 ++++++
 nixos/modules/services/audio/navidrome.md  | 59 ++++++++++++++++++++++
 nixos/modules/services/audio/navidrome.nix |  2 +
 3 files changed, 76 insertions(+)
 create mode 100644 nixos/modules/services/audio/navidrome.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 88cb8f37f146..9e50d4444adb 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -65,6 +65,21 @@
   "module-services-keycloak-unix-socket": [
     "index.html#module-services-keycloak-unix-socket"
   ],
+  "module-services-navidrome": [
+    "index.html#module-services-navidrome"
+  ],
+  "module-services-navidrome-basic-usage": [
+    "index.html#module-services-navidrome-basic-usage"
+  ],
+  "module-services-navidrome-configuration-options": [
+    "index.html#module-services-navidrome-configuration-options"
+  ],
+  "module-services-navidrome-plugins": [
+    "index.html#module-services-navidrome-plugins"
+  ],
+  "module-services-navidrome-secrets": [
+    "index.html#module-services-navidrome-secrets"
+  ],
   "module-services-tandoor-recipes-migrating-media-option-move": [
     "index.html#module-services-tandoor-recipes-migrating-media-option-move",
     "index.html#module-services-tandoor-recipes-migrating-media-option-1"
diff --git a/nixos/modules/services/audio/navidrome.md b/nixos/modules/services/audio/navidrome.md
new file mode 100644
index 000000000000..5ec4083d6b6b
--- /dev/null
+++ b/nixos/modules/services/audio/navidrome.md
@@ -0,0 +1,59 @@
+# Navidrome {#module-services-navidrome}
+
+[Navidrome](https://www.navidrome.org/) is an open source web-based music collection server and streamer.
+
+## Basic usage {#module-services-navidrome-basic-usage}
+
+A minimal configuration with an existing music directory looks like this:
+```nix
+{
+  services.navidrome = {
+    enable = true;
+    settings = {
+      # This folder will be mounted with BindReadOnlyPaths
+      MusicFolder = "/mnt/share/music";
+    };
+  };
+}
+```
+
+This will start the Navidrome service on the default port (`4533`) and start
+scanning your music folder to build the library.
+
+## Configuration Options {#module-services-navidrome-configuration-options}
+
+Navidrome's documentation lists all the [available
+options](https://www.navidrome.org/docs/usage/configuration/options/#available-options)
+for configuring your service. The `services.navidrome.settings` option generates
+a JSON file which should serve for nearly all the options. Some defaults are
+already in place in the module (such as opting out of [Anonymous Data
+Collection](https://www.navidrome.org/docs/usage/admin/insights/)) be sure to
+consult the defaults for more information.
+
+## Secrets {#module-services-navidrome-secrets}
+
+You may have some secret values that you do not want exposed in the Nix store.
+Most configuration values in Navidrome have Environment Variable alternatives
+(start with `ND_` see the docs for more). Create a secret file and set
+`services.navidrome.environmentFile` with the path, Navidrome's systemd unit
+will source this before launching.
+
+## Plugins {#module-services-navidrome-plugins}
+
+Navidrome supports externally created
+[plugins](https://www.navidrome.org/docs/usage/features/plugins/). Some of these
+already exist in Nixpkgs and builders exist for Rust (`pkgs.buildNavidromeRustPlugin`) and Go (`pkgs.buildNavidromeGoPlugin`). Plugins are compiled to WASM so you must reference them using `pkgsCross` instead of directly from `pkgs`, like so: `pkgs.pkgsCross.wasi32.navidromePlugins.<name>`. An example of adding plugins to a Navidrome configuration is as follows:
+```nix
+{
+  services.navidrome = {
+    enable = true;
+    plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [
+      listenbrainz-daily-playlist
+      lyrics-plugin
+    ];
+    settings = {
+      MusicFolder = "/mnt/share/music";
+    };
+  };
+}
+```
diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 3f184dc1dd82..c744df6d2323 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -236,6 +236,8 @@ in
 
       networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.Port ];
     };
+
+  meta.doc = ./navidrome.md;
   meta.maintainers = with maintainers; [
     fsnkty
     tebriel
