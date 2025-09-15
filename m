From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/immich: add VectorChord migration docs
Date: Mon, 15 Sep 2025 12:31:04 +0000
Message-ID: <443145.patch.9e3a0154d32b@nixpkgs.nixlore.dev>
In-Reply-To: <443145@nixpkgs.nixlore.dev>
References: <443145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443145/commits/9e3a0154d32b7ba9473d8fedb1ba39df0284ca1f
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit a9c17c34b1caa83a097177eb003604755a19d404)
---
 nixos/doc/manual/redirects.json            |  6 ++++
 nixos/modules/services/web-apps/immich.md  | 32 ++++++++++++++++++++++
 nixos/modules/services/web-apps/immich.nix |  5 +++-
 3 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/immich.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index aec2e4181092..9b8f5459e797 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -539,6 +539,12 @@
   "module-services-suwayomi-server-extra-config": [
     "index.html#module-services-suwayomi-server-extra-config"
   ],
+  "module-services-immich": [
+    "index.html#module-services-immich"
+  ],
+  "module-services-immich-vectorchord-migration": [
+    "index.html#module-services-immich-vectorchord-migration"
+  ],
   "module-services-plausible": [
     "index.html#module-services-plausible"
   ],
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
index 52b9e8bf7152..415a79790519 100644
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
