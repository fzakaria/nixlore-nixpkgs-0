From: "David Qin" <davidq2010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plumbum: fix darwin build by deselecting test_pgrep
Date: Thu, 13 Aug 2026 05:21:35 +0000
Message-ID: <552121.patch.f9da972193dd@nixpkgs.nixlore.dev>
In-Reply-To: <552121@nixpkgs.nixlore.dev>
References: <552121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552121/commits/f9da972193ddbe3f8fc4a4d1b1af5d282b8aa6eb
X-GitHub-Login: davidq2010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

list_processes() splits each `ps -e -o pid,uid,stat,args` row on
whitespace, which assumes STAT is never empty. macOS leaves STAT blank
for any child process without a controlling tty - true of every process
a nix build spawns - which shifts the split and drops the executable
path from args, so pgrep("[pP]ython") never matches the test process
itself. This is deterministic on darwin, not flaky, and is why no
aarch64-darwin binary is published for this package: every build hits
it. Linux is unaffected because procps' ps always fills STAT.

Confirmed by patching the test to dump its own ProcInfo before
asserting: the test process's own args no longer contained "python",
because the interpreter path was the only place it appeared and that
path had been misparsed into the STAT field instead.

Fixed upstream in tomerfiliba/plumbum#845, with a follow-up correcting
a regression it introduces on real macOS output (negative uid, e.g.
distnoted's uid -2) in tomerfiliba/plumbum#846. Neither has shipped in
a release yet, so this deselects by exact node id rather than waiting -
matching the existing test_local deselect in this same file, which
uses the same idiom for an unrelated environment mismatch. Drop this
once a release contains both fixes.

Assisted-by: ClaudeCode:claude-sonnet-5
---
 pkgs/development/python-modules/plumbum/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
index 137a7a66dd59..ac9bd5efcdc4 100644
--- a/pkgs/development/python-modules/plumbum/default.nix
+++ b/pkgs/development/python-modules/plumbum/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   hatch-vcs,
@@ -62,6 +63,16 @@ buildPythonPackage rec {
   pytestFlags = [
     # broken in nix env
     "--deselect=tests/test_local.py::TestLocalMachine::test_local"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # list_processes() splits `ps -o pid,uid,stat,args` on whitespace; macOS
+    # leaves stat blank for tty-less children, which shifts the split and
+    # drops the executable path from args, so pgrep("[pP]ython") never
+    # matches the test process itself. Fixed upstream but unreleased:
+    # https://github.com/tomerfiliba/plumbum/pull/845 and
+    # https://github.com/tomerfiliba/plumbum/pull/846 (negative uid
+    # follow-up). Once a release carries both, drop this deselect.
+    "--deselect=tests/test_local.py::TestLocalMachine::test_pgrep"
   ];
 
   meta = {
