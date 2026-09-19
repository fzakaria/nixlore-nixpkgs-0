From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/music-assistant: document how to provide service credentials
Date: Sat, 19 Sep 2026 10:18:39 +0000
Message-ID: <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869/commits/342b1af4abceb99175e2f01cb46cde7de45ff96b
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: opencode Big Pickle
---
 .../manual/release-notes/rl-2611.section.md   |  9 +++++++
 .../services/audio/music-assistant.nix        | 26 +++++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e855f9077971..309caccbb5d5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -162,6 +162,15 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `services.music-assistant` no longer ships the service API credentials that upstream bundles
+  only in its official release builds. Providers that rely on them (`spotify`, `qobuz`,
+  `apple_music`, `theaudiodb`, `fanarttv`) no longer work out of the box. Register your own
+  credentials and pass them through `MASS_APP_VAR_*` environment variables or a
+  `MASS_APP_VARS_FILE` JSON file, as described in
+  [](#opt-services.music-assistant.providers). The credentials are not covered by the
+  Apache-2.0 license of the source code and may not be redistributed; see the
+  [upstream NOTICE](https://github.com/music-assistant/server/blob/5456607e50f70fe7b5d9446d6909121c8487f952/NOTICE).
+
 - [`services.freshrss`](#opt-services.freshrss.enable) blocks feeds on local and private networks, such as `127.0.0.1`, LAN or NAT64 addresses, by default since `freshrss` 1.30.0.
   Allow self-hosted feeds, for example from RSS-Bridge, with [](#opt-services.freshrss.internalHostAllowlist) or under *System configuration* in the web UI.
 
diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 947e19c302b8..008ae1bd42ec 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -70,6 +70,32 @@ in
       ];
       description = ''
         List of provider names for which dependencies will be installed.
+
+        Providers that need shared service credentials (`spotify`, `qobuz`, `apple_music`,
+        `theaudiodb`, `fanarttv`) do not work out of the box. Register your own credentials
+        with the service and pass them to Music Assistant through the matching `MASS_APP_VAR_*`
+        environment variable:
+
+        ```nix
+        services.music-assistant.providers = [ "spotify" ];
+
+        systemd.services.music-assistant.environment = {
+          MASS_APP_VAR_SPOTIFY_CLIENT_ID = "your-client-id";
+        };
+        ```
+
+        To pass multiple values at once, point Music Assistant at a JSON map of app variables
+        with the `MASS_APP_VARS_FILE` environment variable. The upstream
+        [app_vars.py](https://github.com/music-assistant/server/blob/dev/music_assistant/helpers/app_vars.py)
+        file lists the supported variables and the provider documentation (for example
+        <https://www.music-assistant.io/music-providers/spotify/>) describes the setup steps.
+        Qobuz and Tidal cannot be configured this way, and Spotify restricts apps registered
+        by third parties.
+
+        Nixpkgs does not ship these credentials: they are bundled only in the official Music
+        Assistant release builds, are not covered by the Apache-2.0 license of the source code
+        and may not be redistributed (see the upstream
+        [NOTICE file](https://github.com/music-assistant/server/blob/dev/NOTICE)).
       '';
     };
   };
