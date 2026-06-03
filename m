From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/mautrix-telegram: document removal of Python-based bridge
Date: Wed, 03 Jun 2026 15:12:30 +0000
Message-ID: <527617.patch.7a6d7aa39f9a@nixpkgs.nixlore.dev>
In-Reply-To: <527617@nixpkgs.nixlore.dev>
References: <527617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527617/commits/7a6d7aa39f9aad45c1c84e56622dc7dc59d15a64
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md          |  2 ++
 nixos/doc/manual/redirects.json               |  9 ++++++++
 .../manual/release-notes/rl-2605.section.md   |  1 +
 .../services/matrix/mautrix-telegram.md       | 22 +++++++++++++++++++
 .../services/matrix/mautrix-telegram.nix      | 12 ++++++----
 5 files changed, 42 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/matrix/mautrix-telegram.md

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index a4a436186729..2959df535db2 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -260,6 +260,8 @@
 
 - The `man-pages` package's outputs have been split. The manual pages are installed into the `man` output, which is installed by default. Binaries (including `diffman-git`, `mansect`, `pdfman`, and `sortman`) are installed into the `out` output, which is not installed by default.
 
+- The `mautrix-telegram` package has been upgraded to the new bridgev2 implementation of Mautrix bridges. This is not a drop-in replacement and will need manual reconfiguration to set up. Refer to [the official release announcement](https://mau.fi/blog/2026-04-mautrix-release/). The old Python bridge has been dropped from nixpkgs as it has not been maintained for a while.
+
 - All Log4Shell vulnerability scanners were removed, as they were all unmaintained upstream and are no longer relevant given that the vulnerability has been fixed upstream for several years.
 
 - Plugins for the JetBrains IDEs have been removed from Nixpkgs.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 5f9265ab667d..88d81d8a294d 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -65,6 +65,15 @@
   "module-services-keycloak-unix-socket": [
     "index.html#module-services-keycloak-unix-socket"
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
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 70c6cdd2d0d6..cc04104dc084 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -290,6 +290,7 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
 - `services.eintopf` has been renamed to [services.lauti](#opt-services.lauti.enable) to align with upstream re-brand as a community online calendar.
 
 - `services.oauth2-proxy.clientSecret` and `services.oauth2-proxy.cookie.secret` have been replaced with [](#opt-services.oauth2-proxy.clientSecretFile) and [](#opt-services.oauth2-proxy.cookie.secretFile) respectively. This was done to ensure secrets don't get made world-readable.
+- `services.mautrix-telegram` has been adapted to support the new Go implementation of Mautrix-Telegram. Reconfiguration of the bridge is neccesary. Support for the old Python bridge has been dropped from NixOS as it has not been maintained for a while. Refer to [the official release announcement](https://mau.fi/blog/2026-04-mautrix-release/).
 
 - [`services.grafana.settings.security.secret_key`](#opt-services.grafana.settings.security.secret_key) doesn't have a
   default value anymore. Please generate your own key or hard-code the old one ("SW2YcwTIb9zpOOhoPsMm") explicitly.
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
index 9f4c14e5f275..fefb49308ed5 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -161,8 +161,12 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [
-    euxane
-    vskilet
-  ];
+  meta = {
+    doc = ./mautrix-telegram.md;
+    maintainers = with lib.maintainers; [
+      bartoostveen
+      euxane
+      vskilet
+    ];
+  };
 }
