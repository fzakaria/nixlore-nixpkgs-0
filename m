From: "frectonz" <fraol0912@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pglite_fusion: init at 0.0.7
Date: Tue, 11 Aug 2026 21:42:33 +0000
Message-ID: <551639.patch.341fa5291a84@nixpkgs.nixlore.dev>
In-Reply-To: <551639@nixpkgs.nixlore.dev>
References: <551639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551639/commits/341fa5291a84be77b7ed0f843e4d3db8dfbda05f
X-GitHub-Login: frectonz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/ext/pglite_fusion.nix      | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pglite_fusion.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix b/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix
new file mode 100644
index 000000000000..46577a5f38d9
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix
@@ -0,0 +1,72 @@
+{
+  buildPgrxExtension,
+  cargo-pgrx_0_18_0,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  postgresql,
+  postgresqlTestExtension,
+}:
+buildPgrxExtension (finalAttrs: {
+  inherit postgresql;
+  cargo-pgrx = cargo-pgrx_0_18_0;
+
+  pname = "pglite_fusion";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "frectonz";
+    repo = "pglite-fusion";
+    tag = finalAttrs.version;
+    hash = "sha256-/BUA3bxp/5di6R574VtAaWqhMWrJYyt2Me3pMBtk76s=";
+  };
+
+  cargoHash = "sha256-954nNwdMDE9tVOvql/fMR8J1pIq64AdKiKlBjl0yqRI=";
+
+  # pgrx tests try to install the extension into the postgresql nix store
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    sql = ''
+      CREATE EXTENSION pglite_fusion;
+
+      CREATE TABLE people (
+        name     TEXT NOT NULL,
+        database SQLITE DEFAULT init_sqlite($sqlite$CREATE TABLE todos (task TEXT)$sqlite$)
+      );
+
+      INSERT INTO people VALUES ('frectonz');
+
+      UPDATE people
+      SET database = execute_sqlite(
+        database,
+        $sqlite$INSERT INTO todos VALUES ('solve multitenancy')$sqlite$
+      )
+      WHERE name = 'frectonz';
+    '';
+    asserts = [
+      {
+        query = ''
+          SELECT get_sqlite_text(sqlite_row, 0)
+          FROM query_sqlite(
+            (SELECT database FROM people WHERE name = 'frectonz'),
+            'SELECT * FROM todos'
+          )
+        '';
+        expected = "'solve multitenancy'";
+        description = "todo stored in the embedded SQLite database can be read back";
+      }
+    ];
+  };
+
+  meta = {
+    description = "PostgreSQL extension for embedding an SQLite database in a column";
+    homepage = "https://github.com/frectonz/pglite-fusion";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frectonz ];
+    platforms = postgresql.meta.platforms;
+  };
+})
