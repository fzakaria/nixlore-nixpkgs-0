From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] xla.tests: run python with -P
Date: Tue, 17 Nov 2026 18:56:01 +0000
Message-ID: <589612.patch.fe4ecbb2cedb@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/fe4ecbb2cedb9a8f60895e075c3fe6887ec744a4
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/xl/xla/tests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xla/tests/default.nix b/pkgs/by-name/xl/xla/tests/default.nix
index cf7fe4751c41..3bb254535579 100644
--- a/pkgs/by-name/xl/xla/tests/default.nix
+++ b/pkgs/by-name/xl/xla/tests/default.nix
@@ -157,7 +157,7 @@ let
       pkgs.glibc.bin
     ];
     text = ''
-      exec python3 ${./install-check.py} ${installConfig} "$@"
+      exec python3 -P ${./install-check.py} ${installConfig} "$@"
     '';
   };
 
@@ -256,7 +256,7 @@ in
           expectSelectedOutput = true;
         };
       configureChecker = pkgs.runCommand "xla-cuda-configure-checker" { } ''
-        ${lib.getExe pkgs.python3} ${./cuda-configure-check-test.py} ${./cuda-configure-check.py} -v \
+        ${lib.getExe pkgs.python3} -P ${./cuda-configure-check-test.py} ${./cuda-configure-check.py} -v \
           > "$out" 2>&1
 
         mkdir -p driver-valid/lib driver-copied-stub/lib driver-linked-stub/lib
