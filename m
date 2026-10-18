From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ki-ng: init at 0.0.20a; ki: switch to use maintained fork
Date: Sun, 18 Oct 2026 06:34:25 +0000
Message-ID: <575506.patch.f650da7a3ff7@nixpkgs.nixlore.dev>
In-Reply-To: <575506@nixpkgs.nixlore.dev>
References: <575506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575506/commits/f650da7a3ff7f56bdf66cb73abbfb913d6159847
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since upstream's development has stopped with the last commit being 3
years ago.

- Changelog:
  - https://github.com/eljamm/ki/blob/53c65d26249c6e7919f16695e886d0f92a5b92fd/CHANGELOG.md
- Diff:
  - https://github.com/eljamm/ki/compare/v0.0.18a..v0.0.19a
  - https://github.com/eljamm/ki/compare/v0.0.19a..v0.0.20a
---
 pkgs/by-name/ki/ki-ng/package.nix             |  73 +++++++++
 pkgs/by-name/ki/ki/fix-beartype-error.patch   |  38 -----
 .../ki/ki/fix-gitpython-remote-url-type.patch |  13 --
 pkgs/by-name/ki/ki/package.nix                |  69 ---------
 ...deprecated-distutils-with-setuptools.patch |  13 --
 .../ki/ki/replace-removed-note-importer.patch |  23 ---
 .../ki/ki/update-to-newer-anki-versions.patch | 141 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 8 files changed, 74 insertions(+), 297 deletions(-)
 create mode 100644 pkgs/by-name/ki/ki-ng/package.nix
 delete mode 100644 pkgs/by-name/ki/ki/fix-beartype-error.patch
 delete mode 100644 pkgs/by-name/ki/ki/fix-gitpython-remote-url-type.patch
 delete mode 100644 pkgs/by-name/ki/ki/package.nix
 delete mode 100644 pkgs/by-name/ki/ki/replace-deprecated-distutils-with-setuptools.patch
 delete mode 100644 pkgs/by-name/ki/ki/replace-removed-note-importer.patch
 delete mode 100644 pkgs/by-name/ki/ki/update-to-newer-anki-versions.patch

diff --git a/pkgs/by-name/ki/ki-ng/package.nix b/pkgs/by-name/ki/ki-ng/package.nix
new file mode 100644
index 000000000000..9cc137e17a33
--- /dev/null
+++ b/pkgs/by-name/ki/ki-ng/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+
+  # dependencies
+  anki,
+
+  # tests
+  gitMinimal,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ki-ng";
+  version = "0.0.20a";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "eljamm";
+    repo = "ki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HUKm5uWPPzSHwuSuDkHS06D9xMAl0jSsPoneXZn5OM8=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = [
+    anki
+  ]
+  ++ (with python3Packages; [
+    beartype
+    colorama
+    git-filter-repo
+    gitpython
+    lark
+    tqdm
+    whatthepatch
+  ]);
+
+  pythonRelaxDeps = [
+    "anki"
+    "tqdm"
+    "click"
+    "beartype"
+    "gitpython"
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    bitstring
+    checksumdir
+    gitMinimal
+    gitpython
+    loguru
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # requires git to not be in path, but git is needed for other tests
+    "test_clone_cleans_up_on_error"
+    "test_clone_clean_up_preserves_directories_that_exist_a_priori"
+  ];
+
+  meta = {
+    description = "Version control for Anki collections";
+    homepage = "https://github.com/eljamm/ki";
+    mainProgram = "ki";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+})
diff --git a/pkgs/by-name/ki/ki/fix-beartype-error.patch b/pkgs/by-name/ki/ki/fix-beartype-error.patch
deleted file mode 100644
index 7f13488e4e0a..000000000000
--- a/pkgs/by-name/ki/ki/fix-beartype-error.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From bd765844b40f88547a2afe90d0e09bf74ff0bd61 Mon Sep 17 00:00:00 2001
-From: eljamm <fedi.jamoussi@protonmail.ch>
-Date: Fri, 31 May 2024 16:48:06 +0100
-Subject: [PATCH] Fix beartype Frozenset error
-
-The `copy_note_media` function wrongly returns a `Frozenset` instead of
-a `Set`, which raises an error for the newest beartype version (v0.18.5)
----
- ki/__init__.py | 6 ++----
- 1 file changed, 2 insertions(+), 4 deletions(-)
-
-diff --git a/ki/__init__.py b/ki/__init__.py
-index 3f29c1a..cc65fae 100644
---- a/ki/__init__.py
-+++ b/ki/__init__.py
-@@ -752,9 +752,7 @@ def media_filenames_in_field(col: Collection, s: str) -> Iterable[str]:
- 
- @curried
- @beartype
--def copy_note_media(
--    col: Collection, src: Dir, tgt: Dir, row: NoteDBRow
--) -> FrozenSet[File]:
-+def copy_note_media(col: Collection, src: Dir, tgt: Dir, row: NoteDBRow) -> Set[File]:
-     """
-     Copy a single note's media files and return the copies as a set. We do this
-     by first filtering for only 'rootfiles', i.e. excluding media files in
-@@ -769,7 +767,7 @@ def copy_note_media(
-     rootfiles = filter(lambda f: f == os.path.basename(f), files)
-     medias: Iterable[File] = filter(F.isfile, map(lambda f: F.chk(src / f), rootfiles))
-     srcdsts = map(lambda file: (file, F.chk(tgt / file.name)), medias)
--    return frozenset(starmap(F.copyfile, srcdsts))
-+    return set(starmap(F.copyfile, srcdsts))
- 
- 
- @curried
--- 
-2.44.1
-
diff --git a/pkgs/by-name/ki/ki/fix-gitpython-remote-url-type.patch b/pkgs/by-name/ki/ki/fix-gitpython-remote-url-type.patch
deleted file mode 100644
index 94151fc9f0b5..000000000000
--- a/pkgs/by-name/ki/ki/fix-gitpython-remote-url-type.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/ki/__init__.py b/ki/__init__.py
-index a9e4877..09ea9c1 100644
---- a/ki/__init__.py
-+++ b/ki/__init__.py
-@@ -1460,7 +1460,7 @@ def _pull2(kirepo: KiRepo, col: Collection) -> Collection:
- 
-     # Create git remote pointing to `remote_repo`, which represents the current
-     # state of the Anki SQLite3 database, and pull it into `lca_repo`.
--    anki_remote = lca_repo.create_remote(REMOTE_NAME, F.gitd(remote_repo))
-+    anki_remote = lca_repo.create_remote(REMOTE_NAME, str(F.gitd(remote_repo)))
-     anki_remote.fetch()
- 
-     # Handle deleted files, preferring `theirs`.
diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
deleted file mode 100644
index 3e8eb657e9b9..000000000000
--- a/pkgs/by-name/ki/ki/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  anki,
-}:
-
-python3Packages.buildPythonApplication {
-  pname = "ki";
-  version = "0-unstable-2023-11-08";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "langfield";
-    repo = "ki";
-    rev = "eb32fbd3229dc1a60bcc76a937ad63f3eb869f65";
-    hash = "sha256-5mQhJhvJQC9835goL3t3DRbD+c4P3KxnOflxvqmxL58=";
-  };
-
-  patches = [
-    ./fix-beartype-error.patch
-    ./replace-deprecated-distutils-with-setuptools.patch
-    ./update-to-newer-anki-versions.patch
-    ./fix-gitpython-remote-url-type.patch
-    ./replace-removed-note-importer.patch
-  ];
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = [
-    anki
-  ]
-  ++ (with python3Packages; [
-    beartype
-    colorama
-    git-filter-repo
-    gitpython
-    lark
-    tqdm
-    whatthepatch
-  ]);
-
-  nativeCheckInputs = with python3Packages; [
-    bitstring
-    checksumdir
-    gitpython
-    loguru
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # requires git to not be in path, but git is needed for other tests
-    "test_clone_cleans_up_on_error"
-    "test_clone_clean_up_preserves_directories_that_exist_a_priori"
-  ];
-
-  dontCheckRuntimeDeps = true;
-
-  meta = {
-    description = "Version control for Anki collections";
-    homepage = "https://github.com/langfield/ki";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ eljamm ];
-  };
-}
diff --git a/pkgs/by-name/ki/ki/replace-deprecated-distutils-with-setuptools.patch b/pkgs/by-name/ki/ki/replace-deprecated-distutils-with-setuptools.patch
deleted file mode 100644
index 0a47f1a731e2..000000000000
--- a/pkgs/by-name/ki/ki/replace-deprecated-distutils-with-setuptools.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/tests/test_integration.py b/tests/test_integration.py
-index 93d3661..ef24fca 100644
---- a/tests/test_integration.py
-+++ b/tests/test_integration.py
-@@ -7,7 +7,7 @@ import sqlite3
- import tempfile
- import subprocess
- from pathlib import Path
--from distutils.dir_util import copy_tree
-+from setuptools._distutils.dir_util import copy_tree
- from importlib.metadata import version
- 
- import git
diff --git a/pkgs/by-name/ki/ki/replace-removed-note-importer.patch b/pkgs/by-name/ki/ki/replace-removed-note-importer.patch
deleted file mode 100644
index 6c65f1a4e072..000000000000
--- a/pkgs/by-name/ki/ki/replace-removed-note-importer.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/ki/__init__.py b/ki/__init__.py
-index e8739e8..e59c88c 100644
---- a/ki/__init__.py
-+++ b/ki/__init__.py
-@@ -44,7 +44,6 @@ from anki.utils import ids2str
- from anki.models import NotetypeDict
- from anki.errors import NotFoundError
- from anki.collection import Collection, Note, OpChangesWithId
--from anki.importing.noteimp import NoteImporter
- 
- from beartype import beartype
- from beartype.typing import (
-@@ -623,8 +622,8 @@ def add_db_note(
-     data: str,
- ) -> Note:
-     """Add a note to the database directly, with a SQL INSERT."""
--    importer = NoteImporter(col, "")
--    importer.addNew(
-+    col.db.executemany(
-+        "insert or replace into notes values (?,?,?,?,?,?,?,?,?,?,?)",
-         [
-             (
-                 nid,
diff --git a/pkgs/by-name/ki/ki/update-to-newer-anki-versions.patch b/pkgs/by-name/ki/ki/update-to-newer-anki-versions.patch
deleted file mode 100644
index e0f8549f120d..000000000000
--- a/pkgs/by-name/ki/ki/update-to-newer-anki-versions.patch
+++ /dev/null
@@ -1,141 +0,0 @@
-diff --git a/ki/__init__.py b/ki/__init__.py
-index 3f29c1a..f4ad950 100644
---- a/ki/__init__.py
-+++ b/ki/__init__.py
-@@ -1321,7 +1321,7 @@ def _clone1(collection: str, directory: str = "") -> git.Repo:
-     try:
-         col = M.collection(col_file)
-         _, _ = _clone2(col, targetdir, msg="Initial commit", silent=False)
--        col.close(save=False)
-+        col.close()
-         kirepo: KiRepo = M.kirepo(targetdir)
-         kirepo.repo.create_tag(LCA)
-         kirepo.repo.close()
-@@ -1404,11 +1404,11 @@ def _pull1() -> None:
-     hashes = list(filter(lambda l: l != "", hashes))
-     if md5sum in hashes[-1]:
-         echo("ki pull: up to date.")
--        col.close(save=False)
-+        col.close()
-         return
- 
-     col = _pull2(kirepo, col)
--    col.close(save=False)
-+    col.close()
- 
- 
- @beartype
-@@ -1545,7 +1545,7 @@ def _push() -> PushResult:
-     # If there are no changes, quit.
-     if len(set(deltas)) == 0:
-         echo("ki push: up to date.")
--        col.close(save=False)
-+        col.close()
-         return PushResult.UP_TO_DATE
- 
-     echo(f"Pushing to '{kirepo.col_file}'")
-@@ -1603,7 +1603,7 @@ def write_collection(
-     do(warn, F.cat(map(push_note(tempcol, timestamp_ns, guids, new_nids), decknotes)))
- 
-     # It is always safe to save changes to the DB, since the DB is a copy.
--    tempcol.close(save=True)
-+    tempcol.close()
- 
-     # Backup collection file and overwrite collection.
-     backup(kirepo)
-@@ -1621,7 +1621,7 @@ def write_collection(
-     renames = filter(lambda a: a.file.name != a.new_name, map(addmedia(col), mbytes))
-     warnings = map(lambda r: RenamedMediaFileWarning(r.file.name, r.new_name), renames)
-     do(warn, warnings)
--    col.close(save=True)
-+    col.close()
- 
-     # Append and commit collection checksum to hashes file.
-     append_md5sum(kirepo.ki, kirepo.col_file.name, F.md5(kirepo.col_file))
-diff --git a/tests/test_integration.py b/tests/test_integration.py
-index e046b8c..93d3661 100644
---- a/tests/test_integration.py
-+++ b/tests/test_integration.py
-@@ -320,7 +320,7 @@ def test_clone_generates_deck_tree_correctly():
-     # Create empty decks.
-     col = opencol(a)
-     do(col.decks.id, [":a:::b:", "blank::blank", "blank::Hello"])
--    col.close(save=True)
-+    col.close()
- 
-     os.chdir(F.mkdtemp())
-     clone(a)
-@@ -401,7 +401,7 @@ def test_clone_writes_media_files():
-     a: File = mkcol([("Basic", ["Default"], 1, ["a", "b[sound:1sec.mp3]"])])
-     col = opencol(a)
-     col.media.add_file(DATA / "media/1sec.mp3")
--    col.close(save=True)
-+    col.close()
-     clone(a)
-     assert (Path(MEDIA) / "1sec.mp3").is_file()
- 
-@@ -883,7 +883,7 @@ def test_push_writes_media():
-     write_basic("Default", ("air", '<img src="bullhorn-lg.png">'))
-     col = opencol(a)
-     col.media.add_file(DATA / "media/bullhorn-lg.png")
--    col.close(save=True)
-+    col.close()
-     F.commitall(repo, ".")
-     repo.close()
-     out = push()
-@@ -987,7 +987,7 @@ def test_push_doesnt_unnecessarily_deduplicate_notetypes():
- 
-     col = opencol(a)
-     models = col.models.all_names_and_ids()
--    col.close(save=False)
-+    col.close()
- 
-     # Remove a note.
-     assert os.path.isfile("Default/a.md")
-@@ -1012,7 +1012,7 @@ def test_push_doesnt_unnecessarily_deduplicate_notetypes():
- 
-     col = opencol(a)
-     assert len(models) == len(col.models.all_names_and_ids())
--    col.close(save=False)
-+    col.close()
- 
- 
- def test_push_is_nontrivial_when_pushed_changes_are_reverted_in_repository():
-diff --git a/tests/test_ki.py b/tests/test_ki.py
-index 5270b56..e5f3297 100644
---- a/tests/test_ki.py
-+++ b/tests/test_ki.py
-@@ -482,7 +482,7 @@ def mkcol(ns: List[NoteSpec]) -> File:
-     file = F.touch(F.mkdtemp(), "a.anki2")
-     col = opencol(file)
-     do(addnote(col), ns)
--    col.close(save=True)
-+    col.close()
-     return F.chk(file)
- 
- 
-@@ -491,7 +491,7 @@ def rm(f: File, nid: int) -> File:
-     """Remove note with given `nid`."""
-     col = opencol(f)
-     col.remove_notes([nid])
--    col.close(save=True)
-+    col.close()
-     return f
- 
- 
-@@ -514,7 +514,7 @@ def edit(f: File, spec: NoteSpec) -> File:
-     """Edit a note with specified nid."""
-     col = opencol(f)
-     editnote(col, spec)
--    col.close(save=True)
-+    col.close()
-     return f
- 
- 
-@@ -531,7 +531,7 @@ def editcol(
-     do(addnote(col), adds)
-     do(editnote(col), edits)
-     col.remove_notes(deletes)
--    col.close(save=True)
-+    col.close()
-     return f
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a2d65dc3f64c..4eb5a05430f2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1338,6 +1338,7 @@ mapAliases {
   kgx = throw "'kgx' has been renamed to/replaced by 'gnome-console'"; # Converted to throw 2025-10-27
   khd = throw "'khd' has been removed as it has been pulled upstream"; # Added 2025-12-18
   khoj = throw "khoj has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
+  ki = warnAlias "'ki' has been renamed to/replaced by its maintained fork 'ki-ng'" ki-ng; # Added 2026-10-25
   kilocode-cli = warnAlias "'kilocode-cli' has been renamed to/replaced by 'kilo'" kilo; # Added 2026-04-30
   kio-fuse = throw "'kio-fuse' has been removed, as Plasma 5 has reached end of life. Use 'kdePackages.kio-fuse' for Plasma 6."; # Added 2026-05-01
   kmplayer = throw "'kmplayer' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
