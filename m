From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vim.tests.test-suite: move temp directories out of the build directory
Date: Tue, 15 Sep 2026 20:37:41 +0000
Message-ID: <563698.patch.679919328179@nixpkgs.nixlore.dev>
In-Reply-To: <563698@nixpkgs.nixlore.dev>
References: <563698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563698/commits/6799193281791a7fa0b36f313f4e0e8c3d9fa808
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'backupskip' defaults to "/tmp/*,$TMPDIR/*,$TEMP/*,$TMP/*". In the
Linux sandbox all three variables are /build, which contains the source
tree, so Vim skips making backups for every test file and
Test_write_backup_symlink finds no backup in its 'backupdir'. Point them
at a fresh subdirectory instead.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/applications/editors/vim/test-suite.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/test-suite.nix b/pkgs/applications/editors/vim/test-suite.nix
index 777f2f48210b..6da8a5c9ad71 100644
--- a/pkgs/applications/editors/vim/test-suite.nix
+++ b/pkgs/applications/editors/vim/test-suite.nix
@@ -19,10 +19,6 @@ vim.overrideAttrs (old: {
       # BusyBox ash, whose banner shows up in the dump.
       "Test_popup_drag_termwin"
 
-      # 'backupskip' contains $TMPDIR/*, $TEMP/* and $TMP/*, which all cover
-      # the build directory.
-      "Test_write_backup_symlink"
-
       # GetLatestVimScripts downloads plugins from vim.org.
       "Test_glvs_default_tar_xz"
       "Test_glvs_default_vba_gz"
@@ -36,6 +32,12 @@ vim.overrideAttrs (old: {
   preCheck = ''
     export TERM=xterm
 
+    # 'backupskip' defaults to include $TMPDIR/*, $TEMP/* and $TMP/*, and the
+    # build directory is inside all of them, so Vim would never write backups
+    # of the test files.
+    export TMPDIR=$(mktemp -d)
+    export TEMP=$TMPDIR TMP=$TMPDIR
+
     # Vim exits when it reads EOF on stdin, which /dev/null in the sandbox gives
     # it immediately: every test that waits for typeahead (getchar(), mappings,
     # 'writedelay', ...) kills the rest of its file. A FIFO opened read-write
