From: "oeilvert" <96994538+oeilvert1997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librechat: set explicit database name in default MONGO_URI
Date: Tue, 15 Sep 2026 13:34:31 +0000
Message-ID: <563584.patch.92e39cc6bb26@nixpkgs.nixlore.dev>
In-Reply-To: <563584@nixpkgs.nixlore.dev>
References: <563584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563584/commits/92e39cc6bb260cea7df3ee26067b75f0c5ffc47a
X-GitHub-Login: oeilvert1997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, when enableLocalDB was true, MONGO_URI defaulted to
mongodb://localhost:27017 without a database name, causing the
MongoDB driver to silently fall back to the "test" database
instead of a dedicated one.

Also documents this as a breaking change in the 26.11 release notes,
including a migration snippet using mongodump/mongorestore.

Resolves #563577

Assisted-by: Claude (claude-sonnet-5)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 14 ++++++++++++++
 nixos/modules/services/web-apps/librechat.nix     |  2 +-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d9d9193ac45f..da0fdfcbd678 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -141,6 +141,20 @@
 
 - `slskd` has been updated to v0.25.0, which renames the `global` option to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).
 
+- `services.librechat` with `enableLocalDB = true` now sets an explicit
+  database name (`LibreChat`) in the default `MONGO_URI`, instead of
+  relying on MongoDB's implicit fallback to the `test` database. This
+  means that on existing deployments, LibreChat will appear to have no
+  users or conversations after upgrading, even though the data is still
+  present in the `test` database. To migrate existing data to the new
+  `LibreChat` database, run (inside the LibreChat container, if
+  applicable):
+
+  ```console
+  mongodump --db=test --out=/tmp/backup
+  mongorestore --db=LibreChat --nsFrom='test.*' --nsTo='LibreChat.*' /tmp/backup/test
+  ```
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
index 932f81404af3..d6e24ac311dd 100644
--- a/nixos/modules/services/web-apps/librechat.nix
+++ b/nixos/modules/services/web-apps/librechat.nix
@@ -286,7 +286,7 @@ in
 
     users.groups.librechat = lib.mkIf (cfg.user == "librechat") { };
 
-    services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017";
+    services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017/LibreChat";
     services.mongodb.enable = lib.mkIf cfg.enableLocalDB true;
 
     services.meilisearch.enable = lib.mkIf cfg.meilisearch.enable true;
