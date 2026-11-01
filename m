From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] mautrix-telegram: 26.09 -> 26.11
Date: Sun, 01 Nov 2026 14:10:08 +0000
Message-ID: <581772.patch.376c95a4ec1b@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/376c95a4ec1b4f225f7337d9ea2c5d55f7d2cf7d
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101141008.rFYadimJs_sUOge30PO4eIIcpoZ1OiL5uoZ90P6qXEo@z>

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 doc/release-notes/rl-2705.section.md           |  5 +++--
 .../manual/release-notes/rl-2705.section.md    |  3 ++-
 .../services/matrix/mautrix/telegram.md        | 12 +++++++++---
 .../services/matrix/mautrix/telegram.nix       | 18 +++++++++++++++---
 pkgs/by-name/ma/mautrix-telegram/package.nix   |  8 ++++----
 5 files changed, 33 insertions(+), 13 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 565c1f67dd49..a643f4ca4701 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -24,9 +24,10 @@
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
-- `mautrix-telegram` 26.09 replaces the Python bridge (0.15.3) with the Go rewrite.
+- `mautrix-telegram` 26.11 replaces the Python bridge (0.15.3) with the Go rewrite.
   To keep an existing bridge, stop the Python bridge and back up its database, configuration, and appservice registration.
-  Run 26.09 against the existing database to migrate it. Check the migrated configuration and verify the bridge works.
+  Run an intermediate Go release ([26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), for example) against the existing database to migrate it. Check the migrated configuration and verify the bridge works before upgrading to 26.11.
+  Do not point 26.11 directly at the Python database: [upstream removed the migration in 26.10](https://github.com/mautrix/telegram/releases/tag/v0.2610.0).
   Migrating the bridge database does not delete messages from Telegram or from existing Matrix rooms. For a Telegram group that is not a supergroup, only one bridged user keeps the original portal room; other users get new rooms that do not inherit the original room history.
   Starting with an empty bridge database instead loses the links between existing Matrix rooms and Telegram chats.
   The old relaybot is not migrated. See the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0) for relay setup and changes to group portals and management rooms.
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 093a45442139..d6e47c03e6e7 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -64,7 +64,8 @@
   (`/var/lib/mautrix-meta-<name>`); relative paths are deprecated.
 
 - **Before upgrading the Python Mautrix-Telegram bridge**, migrate its database
-  with the packaged Go bridge (26.09). Update the settings to the Go schema
+  with an intermediate Go release. The packaged Go bridge (26.11) cannot
+  migrate the Python database directly. Update the settings to the Go schema
   and archive the old `config.json` only after verifying the migration. See
   [Migrate from the Python bridge](#module-services-mautrix-telegram-migrate).
 
diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
index 332b51b213dc..fa13211687bc 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.md
+++ b/nixos/modules/services/matrix/mautrix/telegram.md
@@ -25,11 +25,17 @@ and `settings.homeserver.domain` if the defaults do not match your homeserver.
 ## Migrate from the Python bridge {#module-services-mautrix-telegram-migrate}
 
 Stop the Python bridge and back up its database, configuration, and appservice
-registration. Run the packaged Go bridge (26.09) against the existing
-database to migrate it. Port the settings to NixOS: use `settings.network` for MTProto
+registration. Run an intermediate Go release, such as
+[26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), against the
+existing database. Verify the migration before starting the packaged bridge:
+Go releases starting with 26.10 cannot migrate the Python database.
+
+Port the migrated settings to NixOS: use `settings.network` for MTProto
 credentials and `settings.database` for the database connection. Preserve the
 original encryption pickle key if encryption was enabled. Archive the old
-`config.json` outside the bridge's data directory after verifying the migration.
+`config.json` outside the bridge's data directory after verifying the migration;
+the module refuses to start the Go bridge while that file remains. Moving the
+file alone does not migrate the database.
 
 Existing Telegram and Matrix messages are not erased by migration. In a
 multi-user bridge, only one user keeps the original portal for a Telegram group
diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
index 17314d682be2..e09ba19a286a 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.nix
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -23,9 +23,9 @@ in
             && !(builtins.isString (cfg.settings.appservice.database or null));
           message = ''
             services.mautrix-telegram.settings still contains Python bridge options
-            (telegram, bridge.relaybot, or a string appservice.database). Back up
-            the database and configure the Go bridge using network and
-            database.{type,uri}.
+            (telegram, bridge.relaybot, or a string appservice.database). Migrate the
+            database with mautrix-telegram 26.04–26.09 before starting 26.11 and
+            configure the Go bridge using network and database.{type,uri}.
           '';
         }
       ];
@@ -87,4 +87,16 @@ in
     })
   ];
 
+  # The old NixOS module generated this file for SQLite and PostgreSQL alike.
+  # Do not open the database to determine whether the operator migrated it.
+  systemd.services.mautrix-telegram = lib.mkIf cfg.enable {
+    serviceConfig.ExecCondition = [
+      (pkgs.writeShellScript "mautrix-telegram-check-migration" ''
+        if [ -e config.json ]; then
+          echo "Found legacy $PWD/config.json. Back up the bridge and migrate the Python database using mautrix-telegram 26.04–26.09. After verifying the migration, archive config.json outside the data directory and start the service again." >&2
+          exit 1
+        fi
+      '')
+    ];
+  };
 }
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 24584a181713..f3191a8fbd79 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -10,9 +10,9 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "26.09";
+  version = "26.11";
   # Git tags use a different version scheme from the bridge's reported version.
-  tag = "v0.2609.0";
+  tag = "v0.2611.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "mautrix";
     repo = "telegram";
     inherit (finalAttrs) tag;
-    hash = "sha256-M8kQap14MRh3tlqOe7JxLkJlsNsJY/COztv0AqvdgF0=";
+    hash = "sha256-z3jfjQyh47scBjHNThLn5DluSSS4fT21NAibWyD5Iqc=";
   };
 
-  vendorHash = "sha256-qW/v/QmhQRF2SAMUNXE2mfVGVEp+DU3gESWVRKHqfGM=";
+  vendorHash = "sha256-byvTXR7gy6b/TIVfJ8bwMC/D9vqn6iwjoxBE1gkBNBc=";
 
   ldflags = [
     "-s"
