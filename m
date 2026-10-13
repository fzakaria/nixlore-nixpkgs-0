From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ki: fix build with anki 26.09
Date: Tue, 13 Oct 2026 22:20:47 +0000
Message-ID: <573799.patch.884de875bd3d@nixpkgs.nixlore.dev>
In-Reply-To: <573799@nixpkgs.nixlore.dev>
References: <573799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573799/commits/884de875bd3dffc87f5f79a1bd7d85e0cbc89a89
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ki/ki/package.nix                |  1 +
 .../ki/ki/replace-removed-note-importer.patch | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ki/ki/replace-removed-note-importer.patch

diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
index 5905cedee601..3e8eb657e9b9 100644
--- a/pkgs/by-name/ki/ki/package.nix
+++ b/pkgs/by-name/ki/ki/package.nix
@@ -23,6 +23,7 @@ python3Packages.buildPythonApplication {
     ./replace-deprecated-distutils-with-setuptools.patch
     ./update-to-newer-anki-versions.patch
     ./fix-gitpython-remote-url-type.patch
+    ./replace-removed-note-importer.patch
   ];
 
   build-system = with python3Packages; [
diff --git a/pkgs/by-name/ki/ki/replace-removed-note-importer.patch b/pkgs/by-name/ki/ki/replace-removed-note-importer.patch
new file mode 100644
index 000000000000..6c65f1a4e072
--- /dev/null
+++ b/pkgs/by-name/ki/ki/replace-removed-note-importer.patch
@@ -0,0 +1,23 @@
+diff --git a/ki/__init__.py b/ki/__init__.py
+index e8739e8..e59c88c 100644
+--- a/ki/__init__.py
++++ b/ki/__init__.py
+@@ -44,7 +44,6 @@ from anki.utils import ids2str
+ from anki.models import NotetypeDict
+ from anki.errors import NotFoundError
+ from anki.collection import Collection, Note, OpChangesWithId
+-from anki.importing.noteimp import NoteImporter
+ 
+ from beartype import beartype
+ from beartype.typing import (
+@@ -623,8 +622,8 @@ def add_db_note(
+     data: str,
+ ) -> Note:
+     """Add a note to the database directly, with a SQL INSERT."""
+-    importer = NoteImporter(col, "")
+-    importer.addNew(
++    col.db.executemany(
++        "insert or replace into notes values (?,?,?,?,?,?,?,?,?,?,?)",
+         [
+             (
+                 nid,
