From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] xla.tests.cuda-configure: run python with -P
Date: Tue, 17 Nov 2026 18:56:00 +0000
Message-ID: <589612.patch.e840792fdb7e@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/e840792fdb7ef1b14ce1ce7b1e4cb52408811989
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
 pkgs/by-name/xl/xla/tests/cuda-configure.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xl/xla/tests/cuda-configure.nix b/pkgs/by-name/xl/xla/tests/cuda-configure.nix
index 1657fd170698..5f7881892ac3 100644
--- a/pkgs/by-name/xl/xla/tests/cuda-configure.nix
+++ b/pkgs/by-name/xl/xla/tests/cuda-configure.nix
@@ -53,7 +53,7 @@ xla.overrideAttrs {
       build --subcommands --curses=no "''${bazelFlagsArray[@]}" \
       ${lib.optionalString expectSelectedOutput "--copt=-DXLA_TEST_SELECTED_OUTPUT"} \
       //build_tools/configure:assert_nvcc
-    ${lib.getExe pkgs.python3} ${./cuda-configure-check.py} \
+    ${lib.getExe pkgs.python3} -P ${./cuda-configure-check.py} \
       "$bazelOut/external/local_config_cuda/cuda" ${expected}
     runHook postBuild
   '';
