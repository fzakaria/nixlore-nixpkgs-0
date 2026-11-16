From: "Austin Butler" <austin@butler.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termusic: fix build with system SQLite
Date: Mon, 16 Nov 2026 03:15:03 +0000
Message-ID: <588868.patch.25c81de7898a@nixpkgs.nixlore.dev>
In-Reply-To: <588868@nixpkgs.nixlore.dev>
References: <588868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588868/commits/25c81de7898a2b24edd1fbce7f33d71fe1a8bfb9
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../termusic/enable-sqlite-foreign-keys.patch | 37 +++++++++++++++++++
 pkgs/by-name/te/termusic/package.nix          |  5 +++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/te/termusic/enable-sqlite-foreign-keys.patch

diff --git a/pkgs/by-name/te/termusic/enable-sqlite-foreign-keys.patch b/pkgs/by-name/te/termusic/enable-sqlite-foreign-keys.patch
new file mode 100644
index 000000000000..e75d673564da
--- /dev/null
+++ b/pkgs/by-name/te/termusic/enable-sqlite-foreign-keys.patch
@@ -0,0 +1,37 @@
+diff --git a/lib/src/new_database/mod.rs b/lib/src/new_database/mod.rs
+--- a/lib/src/new_database/mod.rs
++++ b/lib/src/new_database/mod.rs
+@@ -79,6 +79,8 @@ impl Database {
+ 
+     /// Prepare the given Connection for usage.
+     fn new_from_connection(conn: Connection) -> Result<Self> {
++        conn.pragma_update(None, "foreign_keys", true)
++            .context("enable library database foreign keys")?;
+         migrate::migrate(&conn).context("Database migration")?;
+ 
+         let conn = Arc::new(Mutex::new(conn));
+@@ -326,3 +328,24 @@ mod test_utils {
+         assert_eq!(path, Path::new("C:\\somewhere\\else"));
+     }
+ }
++
++#[cfg(test)]
++mod tests {
++    use rusqlite::Connection;
++
++    use super::Database;
++
++    #[test]
++    fn should_enable_foreign_keys() {
++        let conn = Connection::open_in_memory().unwrap();
++        conn.pragma_update(None, "foreign_keys", false).unwrap();
++
++        let db = Database::new_from_connection(conn).unwrap();
++        let foreign_keys: bool = db
++            .get_connection()
++            .pragma_query_value(None, "foreign_keys", |row| row.get(0))
++            .unwrap();
++
++        assert!(foreign_keys);
++    }
++}
diff --git a/pkgs/by-name/te/termusic/package.nix b/pkgs/by-name/te/termusic/package.nix
index dd91891aa281..a6ca387fb5db 100644
--- a/pkgs/by-name/te/termusic/package.nix
+++ b/pkgs/by-name/te/termusic/package.nix
@@ -29,6 +29,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-xFQObWhONoRBAdEZblBDQeQtq/KmaCWWnCwv3XEmG2k=";
 
+  patches = [
+    # https://github.com/tramhao/termusic/pull/803
+    ./enable-sqlite-foreign-keys.patch
+  ];
+
   useNextest = true;
 
   buildFeatures = [
