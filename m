From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] ngn-k: drive repl test with expect
Date: Fri, 27 Nov 2026 17:33:25 +0000
Message-ID: <594272.patch.01f152d359cc@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/01f152d359cc52311c3c8f9bbe18c9d5f6598602
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

script(1) is only available on Linux in nixpkgs (unixtools.script falls
back to util-linux elsewhere, and the util-linux and BSD command lines
differ), and feeding the REPL pre-written stdin through it races against
the REPL switching the terminal to raw mode. expect synchronizes on the
banner and each reply before sending the next line, fails on timeout or
early EOF, and builds on every unix platform.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/ng/ngn-k/package.nix | 34 +++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index ce0d70cb3dd4..bcbba7e88c61 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -5,7 +5,7 @@
   runtimeShell,
   ncurses,
   runCommand,
-  util-linux,
+  expect,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,13 +58,31 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests.repl = runCommand "ngn-k-repl-test" { nativeBuildInputs = [ util-linux ]; } ''
-    printf '\\a\n 2!!7!4\n' \
-      | script -qec ${lib.getExe' finalAttrs.finalPackage "k-repl"} /dev/null \
-        > "$out" 2>&1 || true
-    grep -q 'GNU AFFERO GENERAL PUBLIC LICENSE' "$out"
-    grep -q '0 1 0 1' "$out"
-  '';
+  passthru.tests.repl =
+    runCommand "ngn-k-repl-test"
+      {
+        nativeBuildInputs = [ expect ];
+        meta.timeout = 60;
+      }
+      ''
+        expect <<'EOF'
+        set timeout 60
+        spawn ${lib.getExe' finalAttrs.finalPackage "k-repl"}
+        expect_before timeout { exit 1 } eof { exit 1 }
+        expect "for more info"
+        send {\a}
+        send "\r"
+        expect "GNU AFFERO GENERAL PUBLIC LICENSE"
+        send "2!!7!4\r"
+        expect "0 1 0 1"
+        send {\\}
+        send "\r"
+        expect_before
+        expect eof
+        exit [lindex [wait] 3]
+        EOF
+        touch "$out"
+      '';
 
   passthru.tests.eval = runCommand "ngn-k-eval-test" { } ''
     echo '2!!7!4' > prog.k
