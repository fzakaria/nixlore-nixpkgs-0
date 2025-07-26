From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/immich: add VectorChord migration docs
Date: Sat, 26 Jul 2025 10:48:52 +0000
Message-ID: <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
In-Reply-To: <428568@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568/commits/a9c17c34b1caa83a097177eb003604755a19d404
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/doc/manual/redirects.json               |  6 ++++
 .../manual/release-notes/rl-2511.section.md   |  2 +-
 nixos/modules/services/web-apps/immich.md     | 32 +++++++++++++++++++
 nixos/modules/services/web-apps/immich.nix    |  5 ++-
 4 files changed, 43 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/immich.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index cf54c4ce7982..71db87272332 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -605,6 +605,12 @@
   "module-services-suwayomi-server-extra-config": [
     "index.html#module-services-suwayomi-server-extra-config"
   ],
+  "module-services-immich": [
+    "index.html#module-services-immich"
+  ],
+  "module-services-immich-vectorchord-migration": [
+    "index.html#module-services-immich-vectorchord-migration"
+  ],
   "module-services-paisa": [
     "index.html#module-services-paisa"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index d45b7591cd76..ff61c37c2cf6 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -198,7 +198,7 @@
 
 - `services.ntpd-rs` now performs configuration validation.
 
-- Immich now has support for [VectorChord](https://github.com/tensorchord/VectorChord) when using the PostgreSQL configuration provided by `services.immich.database.enable`, which replaces `pgvecto-rs`. VectorChord support can be toggled with the option `services.immich.database.enableVectorChord`. Additionally, `pgvecto-rs` support is now disabled from NixOS 25.11 onwards using the option `services.immich.database.enableVectors`. This option will be removed fully in the future once Immich drops support for `pgvecto-rs` fully.
+- Immich now has support for [VectorChord](https://github.com/tensorchord/VectorChord) when using the PostgreSQL configuration provided by `services.immich.database.enable`, which replaces `pgvecto-rs`. VectorChord support can be toggled with the option `services.immich.database.enableVectorChord`. Additionally, `pgvecto-rs` support is now disabled from NixOS 25.11 onwards using the option `services.immich.database.enableVectors`. This option will be removed fully in the future once Immich drops support for `pgvecto-rs` fully. See [Immich migration instructions](#module-services-immich-vectorchord-migration)
 
 - `services.postsrsd` now automatically integrates with the local Postfix instance, when enabled. This behavior can disabled using the [services.postsrsd.configurePostfix](#opt-services.postsrsd.configurePostfix) option.
 
diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
new file mode 100644
index 000000000000..2987d584e646
--- /dev/null
+++ b/nixos/modules/services/web-apps/immich.md
@@ -0,0 +1,32 @@
+# Immich {#module-services-immich}
+
+[Immich](https://immich.app/) is a self-hosted photo and video management
+solution, similar to SaaS offerings like Google Photos.
+
+## Migrating from `pgvecto-rs` to VectorChord (pre-25.11 installations) {#module-services-immich-vectorchord-migration}
+
+Immich instances that were setup before 25.11 (as in
+`system.stateVersion = 25.11;`) will be automatically migrated to VectorChord.
+Note that this migration is not reversible, so database dumps should be created
+if desired.
+
+See [Immich documentation][vectorchord-migration-docs] for more details about
+the automatic migration.
+
+After a successful migration, `pgvecto-rs` should be removed from the database
+installation, unless other applications depend on it.
+
+1. Make sure VectorChord is enabled ([](#opt-services.immich.database.enableVectorChord)) and Immich has completed the migration. Refer to the [Immich documentation][vectorchord-migration-docs] for details.
+2. Run the following two statements in the PostgreSQL database using a superuser role in Immich's database.
+
+    ```sql
+    DROP EXTENSION vectors;
+    DROP SCHEMA vectors;
+    ```
+
+    - You may use the following command to run these statements against the database: `sudo -u postgres psql immich` (Replace `immich` with the value of [](#opt-services.immich.database.name))
+
+3. Disable `pgvecto-rs` by setting [](#opt-services.immich.database.enableVectors) to `false`.
+4. Rebuild and switch.
+
+[vectorchord-migration-docs]: https://immich.app/docs/administration/postgres-standalone/#migrating-to-vectorchord
diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 164431e573d7..6fdfb0c831b5 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -436,5 +436,8 @@ in
     };
     users.groups = mkIf (cfg.group == "immich") { immich = { }; };
   };
-  meta.maintainers = with lib.maintainers; [ jvanbruegge ];
+  meta = {
+    maintainers = with lib.maintainers; [ jvanbruegge ];
+    doc = ./immich.md;
+  };
 }
