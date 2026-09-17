From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.llm: 0.31.1 -> 0.35
Date: Thu, 17 Sep 2026 21:45:45 +0000
Message-ID: <564354.patch.52e7a61a2cde@nixpkgs.nixlore.dev>
In-Reply-To: <564354@nixpkgs.nixlore.dev>
References: <564354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564354/commits/52e7a61a2cde4c2010899108be378b993ce5709e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm/default.nix            | 12 ++--
 ...ommit-inside-content_hash-embeddings.patch | 66 -------------------
 2 files changed, 4 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/development/python-modules/llm/do-not-commit-inside-content_hash-embeddings.patch

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index eeb9194dbafb..3c24898262a6 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -10,6 +10,7 @@
   setuptools,
   click-default-group,
   condense-json,
+  httpx2,
   numpy,
   openai,
   pip,
@@ -166,7 +167,7 @@ let
   );
   llm = buildPythonPackage (finalAttrs: {
     pname = "llm";
-    version = "0.31.1";
+    version = "0.35";
     pyproject = true;
     __structuredAttrs = true;
 
@@ -176,17 +177,11 @@ let
       owner = "simonw";
       repo = "llm";
       tag = finalAttrs.version;
-      hash = "sha256-XxQ6IQyuO1rxQtiyb4VGrM7uGoffuNN5BhyI4YDxnZg=";
+      hash = "sha256-vaoNxU1KIuT7EV9uiCAA7JamtwExONPlnmjioDE3wH8=";
     };
 
     patches = [
       ./001-disable-install-uninstall-commands.patch
-      # Remove when https://github.com/simonw/llm/pull/1525 gets merged.
-      ./do-not-commit-inside-content_hash-embeddings.patch
-      (fetchpatch2 {
-        url = "https://github.com/simonw/llm/commit/67adad2c10be5c1898e3e1a664adb573f5d032cf.patch";
-        hash = "sha256-7+sBQvef94ZTUrqNKVzHzjFADNj1KNzA2tbGs5btwNA=";
-      })
     ];
 
     postPatch = ''
@@ -197,6 +192,7 @@ let
     dependencies = [
       click-default-group
       condense-json
+      httpx2
       numpy
       openai
       pip
diff --git a/pkgs/development/python-modules/llm/do-not-commit-inside-content_hash-embeddings.patch b/pkgs/development/python-modules/llm/do-not-commit-inside-content_hash-embeddings.patch
deleted file mode 100644
index 003786de207a..000000000000
--- a/pkgs/development/python-modules/llm/do-not-commit-inside-content_hash-embeddings.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-From db03b44068e71f5266b720eb68ecae50e3e14303 Mon Sep 17 00:00:00 2001
-From: Ewerton Silva <ewertoncom297@gmail.com>
-Date: Sat, 11 Jul 2026 23:50:58 -0300
-Subject: [PATCH] fix: do not commit inside the content_hash embeddings
- migration
-
----
- llm/embeddings_migrations.py | 21 ++++++++++-----------
- tests/test_migrate.py        | 12 ++++++++++++
- 2 files changed, 22 insertions(+), 11 deletions(-)
-
-diff --git a/llm/embeddings_migrations.py b/llm/embeddings_migrations.py
-index 96444bd65..595a692d9 100644
---- a/llm/embeddings_migrations.py
-+++ b/llm/embeddings_migrations.py
-@@ -62,17 +62,16 @@ def random_md5():
-     db.conn.create_function("temp_md5", 1, md5)
-     db.conn.create_function("temp_random_md5", 0, random_md5)
- 
--    with db.conn:
--        db.execute("""
--            update embeddings
--            set content_hash = temp_md5(content)
--            where content is not null
--        """)
--        db.execute("""
--            update embeddings
--            set content_hash = temp_random_md5()
--            where content is null
--        """)
-+    db.execute("""
-+        update embeddings
-+        set content_hash = temp_md5(content)
-+        where content is not null
-+    """)
-+    db.execute("""
-+        update embeddings
-+        set content_hash = temp_random_md5()
-+        where content is null
-+    """)
- 
-     db["embeddings"].create_index(["content_hash"])
- 
-diff --git a/tests/test_migrate.py b/tests/test_migrate.py
-index 705021100..e74b1554b 100644
---- a/tests/test_migrate.py
-+++ b/tests/test_migrate.py
-@@ -117,6 +117,18 @@ def test_migrations_for_embeddings():
-     assert db["embeddings"].foreign_keys[0].other_table == "collections"
- 
- 
-+@pytest.mark.skipif(
-+    not hasattr(sqlite_utils.Database, "atomic"),
-+    reason="sqlite-utils 4 and higher run each migration inside a transaction",
-+)
-+def test_embeddings_migrations_do_not_commit():
-+    # https://github.com/simonw/llm/issues/1523
-+    db = sqlite_utils.Database(memory=True)
-+    for migration in embeddings_migrations.pending(db):
-+        with db.atomic():
-+            migration.fn(db)
-+
-+
- def test_backfill_content_hash():
-     db = sqlite_utils.Database(memory=True)
-     # Run migrations up to but not including m004_store_content_hash
