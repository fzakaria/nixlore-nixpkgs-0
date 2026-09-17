From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/40] python3Packages.llm: 0.31.1 -> 0.35
Date: Thu, 17 Sep 2026 21:42:11 +0000
Message-ID: <564353.patch.97fbbb128d6e@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/97fbbb128d6e4633878eb1c01741a206e9ce48f2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm/default.nix            | 21 ++----
 ...ommit-inside-content_hash-embeddings.patch | 66 -------------------
 2 files changed, 6 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/development/python-modules/llm/do-not-commit-inside-content_hash-embeddings.patch

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index eeb9194dbafb..b42444064c50 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -4,13 +4,13 @@
   callPackage,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   pytestCheckHook,
-  replaceVars,
   setuptools,
   click-default-group,
   condense-json,
+  httpx2,
   numpy,
+  httpx2-pytest,
   openai,
   pip,
   pluggy,
@@ -22,9 +22,7 @@
   sqlite-migrate,
   cogapp,
   pytest-asyncio,
-  pytest-httpx,
   pytest-recording,
-  sqlite,
   sqlite-utils,
   syrupy,
   llm-echo,
@@ -166,7 +164,7 @@ let
   );
   llm = buildPythonPackage (finalAttrs: {
     pname = "llm";
-    version = "0.31.1";
+    version = "0.35";
     pyproject = true;
     __structuredAttrs = true;
 
@@ -176,17 +174,11 @@ let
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
@@ -197,7 +189,7 @@ let
     dependencies = [
       click-default-group
       condense-json
-      numpy
+      httpx2
       openai
       pip
       pluggy
@@ -206,7 +198,6 @@ let
       python-ulid
       pyyaml
       setuptools # for pkg_resources
-      sqlite-migrate
       sqlite-utils
     ];
 
@@ -214,7 +205,7 @@ let
       cogapp
       numpy
       pytest-asyncio
-      pytest-httpx
+      httpx2-pytest
       pytest-recording
       syrupy
       pytestCheckHook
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
