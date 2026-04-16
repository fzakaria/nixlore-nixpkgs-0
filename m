From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/mautrix-telegram: document removal of Python-based bridge
Date: Thu, 16 Apr 2026 17:37:59 +0000
Message-ID: <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662/commits/61a0ad6c20b7b96cc132911582fbe4121d04e92d
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  2 ++
 nixos/doc/manual/redirects.json               |  9 ++++++++
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../services/matrix/mautrix-telegram.md       | 22 +++++++++++++++++++
 .../services/matrix/mautrix-telegram.nix      | 13 ++++++-----
 5 files changed, 43 insertions(+), 5 deletions(-)
 create mode 100644 nixos/modules/services/matrix/mautrix-telegram.md

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 750693bb6c98..a2d30f501188 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -43,6 +43,8 @@
     Users who must continue using ingress-nginx will now need to manually provide the rke2-images-ingress-nginx tarball.
   - Future Removal: The ingress-nginx chart will not receive any additional updates and will be completely removed in v1.37 for community users.
 
+- The `mautrix-telegram` package has been upgraded to the new bridgev2 implementation of Mautrix bridges. This is not a drop-in replacement and will need manual reconfiguration to set up. Refer to [the official release announcement](https://mau.fi/blog/2026-04-mautrix-release/). The old Python bridge will be dropped from nixpkgs as it has not been maintained for a while.
+
 - `buildFHSEnvChroot` has been removed after deprecation in 23.05.
 
 - `requireFile` now sets `meta.license = lib.licenses.unfree` by default. Users of `requireFile`-based derivations that preserve this default will need to explicitly allow their evaluation as described in [](#sec-allow-unfree).
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 264b17c856e8..1965b8325e05 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -101,6 +101,15 @@
   "module-services-mautrix-discord-troubleshooting": [
     "index.html#module-services-mautrix-discord-troubleshooting"
   ],
+  "module-services-mautrix-telegram": [
+    "index.html#module-services-mautrix-telegram"
+  ],
+  "module-services-mautrix-telegram-configuration": [
+    "index.html#module-services-mautrix-telegram-configuration"
+  ],
+  "module-services-mautrix-telegram-migrate": [
+    "index.html#module-services-mautrix-telegram-migrate"
+  ],
   "module-services-tandoor-recipes-migrating-media-option-move": [
     "index.html#module-services-tandoor-recipes-migrating-media-option-move",
     "index.html#module-services-tandoor-recipes-migrating-media-option-1"
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0252bcb370ea..39a0c889c012 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -42,6 +42,8 @@
 
 - `services.firezone.server.provision` has been removed due to it being unmaintanable. Remove all uses of provisioning and use the WebUI to configure firezone.
 
+- `services.mautrix-telegram` has been adapted to support the new Go implementation of Mautrix-Telegram. Reconfiguration of the bridge is neccesary after switching to the new `mautrix-telegram-go` package. Support for the old Python bridge will be dropped from NixOS as it has not been maintained for a while. Refer to [the official release announcement](https://mau.fi/blog/2026-04-mautrix-release/).
+
 - The `services.syncthing` module now updates the Syncthing REST API using partial updates (`PATCH`) instead of full replacements (`PUT`) for general settings. Updating these settings was broken and prone to errors after updates, see [#428808](https://github.com/NixOS/nixpkgs/issues/428808) and [#528889](https://github.com/NixOS/nixpkgs/issues/528889). As a result, settings modified manually through the Syncthing Web UI that are not explicitly defined in your Nix configuration will now persist across rebuilds.
 
 - `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
diff --git a/nixos/modules/services/matrix/mautrix-telegram.md b/nixos/modules/services/matrix/mautrix-telegram.md
new file mode 100644
index 000000000000..9b178b3b7e65
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix-telegram.md
@@ -0,0 +1,22 @@
+# Mautrix-Telegram {#module-services-mautrix-telegram}
+
+[Mautrix-Telegram](https://github.com/mautrix/telegram) is a Matrix-Telegram puppeting bridge.
+
+## Configuration {#module-services-mautrix-telegram-configuration}
+
+1. Set [](#opt-services.mautrix-telegram.enable) to `true`. The service will use
+   SQLite by default.
+2. To create your configuration check the default configuration for
+   [](#opt-services.mautrix-telegram.settings). To obtain the complete default
+   configuration, run `nix-shell -p mautrix-telegram --run "mautrix-telegram -e"`.
+
+::: {.warning}
+Mautrix-Telegram allows for some options like `network.api_hash`,
+`appservice.as_token`, and `appservice.hs_token`. Since these values should
+not be world-readable, set them using [](#opt-services.mautrix-telegram.environmentFile).
+:::
+
+## Migrating from the Python version {#module-services-mautrix-telegram-migrate}
+
+Migrating from a pre-bridgev2 setup is not possible. See also:
+[the official release announcement](https://mau.fi/blog/2026-04-mautrix-release/).
diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
index a53f7d840041..88f557dd4f55 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -247,9 +247,12 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [
-    bartoostveen
-    euxane
-    vskilet
-  ];
+  meta = {
+    doc = ./mautrix-telegram.md;
+    maintainers = with maintainers; [
+      bartoostveen
+      euxane
+      vskilet
+    ];
+  };
 }
