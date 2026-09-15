From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vim: add upstream test suite to passthru.tests
Date: Tue, 15 Sep 2026 20:37:39 +0000
Message-ID: <563698.patch.91cb8a314c47@nixpkgs.nixlore.dev>
In-Reply-To: <563698@nixpkgs.nixlore.dev>
References: <563698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563698/commits/91cb8a314c4710ffe0ce590ea36665816dc64c84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run Vim's own test suite (make test) against the vim derivation as
vim.tests.test-suite, rather than in vim's checkPhase, so a flaky
timing test cannot break the vim build itself.

Vim exits as soon as it reads EOF on stdin, which /dev/null in the
sandbox delivers immediately: every test that waits for typeahead
(getchar(), mappings, 'writedelay', ...) makes Vim exit and abandons
the rest of its file. Give the tests a FIFO opened read-write, which
never reaches EOF; that takes the suite from 6349 tests run with 33
failures to 7862 run.

Skip the remaining failures for now, grouped by reason.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/applications/editors/vim/default.nix    |  2 +
 pkgs/applications/editors/vim/test-suite.nix | 52 ++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/test-suite.nix

diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index 314b231809d5..9d063c888f1b 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -96,4 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   __impureHostDeps = [ "/dev/ptmx" ];
+
+  passthru.tests.test-suite = callPackage ./test-suite.nix { vim = finalAttrs.finalPackage; };
 })
diff --git a/pkgs/applications/editors/vim/test-suite.nix b/pkgs/applications/editors/vim/test-suite.nix
new file mode 100644
index 000000000000..26a059e5bf7d
--- /dev/null
+++ b/pkgs/applications/editors/vim/test-suite.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  vim,
+  writableTmpDirAsHomeHook,
+}:
+
+# Vim's own test suite (src/testdir), run against the vim derivation.
+vim.overrideAttrs (old: {
+  pname = "${old.pname}-test-suite";
+
+  doCheck = true;
+
+  env = old.env or { } // {
+    # Test functions matching this Vim regex are skipped; see src/testdir/runtest.vim.
+    TEST_SKIP_PAT = lib.concatMapStringsSep "\\|" (test: "^${test}(") [
+      # :terminal runs /bin/sh, which is BusyBox ash in the sandbox; its banner
+      # shows up in the screendumps.
+      "Test_popup_drag_termwin"
+      "Test_popup_opacity_global_terminal_close_no_leftover"
+      "Test_popup_opacity_tablocal_terminal_close_no_leftover"
+      "Test_popup_opacity_terminal_move_no_leftover"
+
+      # 'backupskip' contains $TMPDIR/*, $TEMP/* and $TMP/*, which all cover
+      # the build directory.
+      "Test_write_backup_symlink"
+
+      # GetLatestVimScripts downloads plugins from vim.org.
+      "Test_glvs_default_tar_xz"
+      "Test_glvs_default_vba_gz"
+      "Test_glvs_default_vim_bz2"
+      "Test_glvs_default_vmb"
+    ];
+  };
+
+  nativeCheckInputs = old.nativeCheckInputs or [ ] ++ [ writableTmpDirAsHomeHook ];
+
+  preCheck = ''
+    export TERM=xterm
+
+    # Vim exits when it reads EOF on stdin, which /dev/null in the sandbox gives
+    # it immediately: every test that waits for typeahead (getchar(), mappings,
+    # 'writedelay', ...) kills the rest of its file. A FIFO opened read-write
+    # never reaches EOF.
+    mkfifo "$TMPDIR/stdin"
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    make test <>"$TMPDIR/stdin"
+    runHook postCheck
+  '';
+})
