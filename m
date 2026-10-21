From: "PhysShell" <45852143+PhysShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/command-not-found: stop prompting on EOF
Date: Wed, 21 Oct 2026 05:44:24 +0000
Message-ID: <576697.patch.7df3043c75f4@nixpkgs.nixlore.dev>
In-Reply-To: <576697@nixpkgs.nixlore.dev>
References: <576697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576697/commits/7df3043c75f4b7b507bc8fe8fb1e50477798c1ed
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With NIX_AUTO_RUN set, both prompts read the answer with <STDIN> in a
`while (1)` loop and never check for EOF. After Ctrl-D, or when stdin is
closed or at the end of a pipe, every read returns undef immediately, so
the loop spins and prints the prompt plus a Perl warning as fast as it
can (over 100 MB of output in 3 seconds) until it is interrupted.

Treat EOF as declining and exit 127, as when auto-run is off.

Add nixosTests.command-not-found-auto-run, which answers both prompts
through a pipe and on a pty, including Ctrl-D and EOF after invalid
input.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../command-not-found/command-not-found.pl    | 10 ++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/command-not-found-auto-run.nix    | 90 +++++++++++++++++++
 3 files changed, 99 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/command-not-found-auto-run.nix

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index 306798609ec5..b95b6faaffa0 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -49,7 +49,10 @@ if ($len == 0) {
         if ($ENV{"NIX_AUTO_RUN_INTERACTIVE"} // "") {
             while (1) {
                 print STDERR "'$program' from package '$package' will be run, confirm? [yn]: ";
-                chomp(my $confirm = <STDIN>);
+                my $confirm = <STDIN>;
+                # EOF (Ctrl-D, closed stdin) would re-prompt forever
+                exit 127 unless defined $confirm;
+                chomp $confirm;
                 if (lc $confirm eq "n") {
                     exit 0;
                 } elsif (lc $confirm eq "y") {
@@ -77,7 +80,10 @@ EOF
             print STDERR "Your choice [1-${len}]: ";
             # 0 can be invalid user input like non-number string
             # so we start from 1
-            $choice = <STDIN> + 0;
+            my $line = <STDIN>;
+            # EOF (Ctrl-D, closed stdin) would re-prompt forever
+            exit 127 unless defined $line;
+            $choice = $line + 0;
             if (1 <= $choice && $choice <= $len) {
                 exec("nix-shell", "-p", @$res[$choice - 1]->{package},
                     "--run", shell_quote("exec", @ARGV));
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fd9cc2d9ebae..d4dc7588fb0f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -452,6 +452,7 @@ in
   coder = runTest ./coder.nix;
   collectd = runTest ./collectd.nix;
   commafeed = runTest ./commafeed.nix;
+  command-not-found-auto-run = runTest ./command-not-found-auto-run.nix;
   connman = runTest ./connman.nix;
   console = runTest ./console.nix;
   console-xkb-and-i18n = runTest ./console-xkb-and-i18n.nix;
diff --git a/nixos/tests/command-not-found-auto-run.nix b/nixos/tests/command-not-found-auto-run.nix
new file mode 100644
index 000000000000..e669ed328ad0
--- /dev/null
+++ b/nixos/tests/command-not-found-auto-run.nix
@@ -0,0 +1,90 @@
+{ pkgs, ... }:
+
+let
+  # `one` has one candidate (y/n prompt), `two` has two (numbered prompt).
+  db = pkgs.runCommand "programs.sqlite" { nativeBuildInputs = [ pkgs.sqlite ]; } ''
+    sqlite3 $out <<'EOF'
+    CREATE TABLE Programs (
+      name text not null,
+      system text not null,
+      package text not null,
+      primary key (name, system, package)
+    );
+    INSERT INTO Programs VALUES
+      ('one', 'test', 'pkg-a'),
+      ('two', 'test', 'pkg-a'),
+      ('two', 'test', 'pkg-b');
+    EOF
+  '';
+
+  fakeNixShell = pkgs.writeShellScriptBin "nix-shell" ''
+    echo "FAKE-NIX-SHELL $*"
+  '';
+
+  # cnf-answer pipe|pty KEYS PROGRAM types KEYS (printf %b) at the prompt. On a
+  # pty the fifo stays open, so the only EOF is a typed Ctrl-D (\004); timeout
+  # stops a looping prompt and head keeps its output out of the test driver.
+  cnfAnswer = pkgs.writeShellScriptBin "cnf-answer" ''
+    mode=$1 keys=$2 program=$3
+    export NIX_SYSTEM=test NIX_AUTO_RUN=1 NIX_AUTO_RUN_INTERACTIVE=1
+    export PATH=${fakeNixShell}/bin:$PATH
+    case $mode in
+      pipe)
+        printf '%b' "$keys" | timeout 10 command-not-found "$program" 2>&1 | head -c 4096
+        exit "''${PIPESTATUS[1]}"
+        ;;
+      pty)
+        fifo=$(mktemp -u)
+        mkfifo "$fifo"
+        exec 3<>"$fifo"
+        printf '%b' "$keys" >&3
+        timeout 10 script -qec "command-not-found $program" /dev/null <"$fifo" 2>&1 | head -c 4096
+        exit "''${PIPESTATUS[0]}"
+        ;;
+    esac
+  '';
+in
+{
+  name = "command-not-found-auto-run";
+
+  nodes.machine = {
+    programs.command-not-found = {
+      enable = true;
+      dbPath = db;
+    };
+    environment.systemPackages = [ cnfAnswer ];
+  };
+
+  testScript = /* python */ ''
+    import shlex
+
+    machine.wait_for_unit("multi-user.target")
+
+    def answer(mode, keys, program, status, prompts, ran=None):
+        with subtest(f"{mode}: {program} <- {keys}"):
+            got, out = machine.execute(f"cnf-answer {mode} {shlex.quote(keys)} {program}")
+            seen = out.count("confirm? [yn]") + out.count("Your choice")
+            assert got == status, f"exit status {got}, expected {status}:\n{out}"
+            assert seen == prompts, f"{seen} prompts, expected {prompts}:\n{out}"
+            if ran is None:
+                assert "FAKE-NIX-SHELL" not in out, f"ran something:\n{out}"
+            else:
+                assert f"FAKE-NIX-SHELL -p {ran} --run exec {program}" in out, out
+
+    for mode in ["pipe", "pty"]:
+        answer(mode, r"y\n", "one", 0, 1, ran="pkg-a")
+        answer(mode, r"n\n", "one", 0, 1)
+        answer(mode, r"x\nn\n", "one", 0, 2)
+        answer(mode, r"2\n", "two", 0, 1, ran="pkg-b")
+        answer(mode, r"0\nabc\n1\n", "two", 0, 3, ran="pkg-a")
+
+    answer("pipe", r"", "one", 127, 1)
+    answer("pipe", r"x\n", "one", 127, 2)
+    answer("pipe", r"", "two", 127, 1)
+    answer("pipe", r"0\n3\n", "two", 127, 3)
+    answer("pty", r"\004", "one", 127, 1)
+    answer("pty", r"x\n\004", "one", 127, 2)
+    answer("pty", r"\004", "two", 127, 1)
+    answer("pty", r"9\n\004", "two", 127, 2)
+  '';
+}
