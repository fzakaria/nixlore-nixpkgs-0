From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vim.tests.test-suite: run :terminal popup tests with bash
Date: Tue, 15 Sep 2026 20:37:40 +0000
Message-ID: <563698.patch.be6ca7fc87ed@nixpkgs.nixlore.dev>
In-Reply-To: <563698@nixpkgs.nixlore.dev>
References: <563698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563698/commits/be6ca7fc87ed001ed533b3e2798e4c3e3034c7aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The popup opacity tests open a :terminal with 'shell' set to /bin/sh,
which is BusyBox ash in the Nix sandbox. Its interactive banner shows up
in the screendumps. Point them at bash instead.

Test_popup_drag_termwin stays skipped: its screendump contains the
literal "/bin/sh" in the terminal status line, so the shell cannot be
replaced, and the sandbox /bin/sh comes from the builder's Nix config.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/applications/editors/vim/test-suite.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/test-suite.nix b/pkgs/applications/editors/vim/test-suite.nix
index 26a059e5bf7d..777f2f48210b 100644
--- a/pkgs/applications/editors/vim/test-suite.nix
+++ b/pkgs/applications/editors/vim/test-suite.nix
@@ -1,6 +1,7 @@
 {
   lib,
   vim,
+  bashInteractive,
   writableTmpDirAsHomeHook,
 }:
 
@@ -13,12 +14,10 @@ vim.overrideAttrs (old: {
   env = old.env or { } // {
     # Test functions matching this Vim regex are skipped; see src/testdir/runtest.vim.
     TEST_SKIP_PAT = lib.concatMapStringsSep "\\|" (test: "^${test}(") [
-      # :terminal runs /bin/sh, which is BusyBox ash in the sandbox; its banner
-      # shows up in the screendumps.
+      # The screendump shows "/bin/sh" in the :terminal status line, so the
+      # shell cannot be swapped for bash (see preCheck); the sandbox /bin/sh is
+      # BusyBox ash, whose banner shows up in the dump.
       "Test_popup_drag_termwin"
-      "Test_popup_opacity_global_terminal_close_no_leftover"
-      "Test_popup_opacity_tablocal_terminal_close_no_leftover"
-      "Test_popup_opacity_terminal_move_no_leftover"
 
       # 'backupskip' contains $TMPDIR/*, $TEMP/* and $TMP/*, which all cover
       # the build directory.
@@ -42,6 +41,11 @@ vim.overrideAttrs (old: {
     # 'writedelay', ...) kills the rest of its file. A FIFO opened read-write
     # never reaches EOF.
     mkfifo "$TMPDIR/stdin"
+
+    # These tests run :terminal with /bin/sh, which is BusyBox ash in the
+    # sandbox; its banner shows up in the screendumps.
+    substituteInPlace src/testdir/test_popupwin.vim \
+      --replace-fail "shell=/bin/sh" "shell=${lib.getExe' bashInteractive "sh"}"
   '';
 
   checkPhase = ''
