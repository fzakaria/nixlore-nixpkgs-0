From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.nixseparatedebuginfod: fix now that nix is not compiled with debuginfo
Date: Tue, 21 Oct 2025 20:40:02 +0000
Message-ID: <454335.patch.8b31d8f65a4a@nixpkgs.nixlore.dev>
In-Reply-To: <454335@nixpkgs.nixlore.dev>
References: <454335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454335/commits/8b31d8f65a4a760b8e0894932a9c5bcf7746e7a4
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: On master, I want to remove nixseparatedebuginfod and replace it with nixseparatedebuginfod2 instead. This is done in https://github.com/NixOS/nixpkgs/pull/452053
---
 nixos/tests/nixseparatedebuginfod.nix | 30 +++++++++++++++------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/nixseparatedebuginfod.nix b/nixos/tests/nixseparatedebuginfod.nix
index bb9f8c9f43be..9e525cd59639 100644
--- a/nixos/tests/nixseparatedebuginfod.nix
+++ b/nixos/tests/nixseparatedebuginfod.nix
@@ -1,5 +1,9 @@
 import ./make-test-python.nix (
-  { pkgs, lib, ... }:
+  {
+    pkgs,
+    lib,
+    ...
+  }:
   let
     secret-key = "key-name:/COlMSRbehSh6YSruJWjL+R0JXQUKuPEn96fIb+pLokEJUjcK/2Gv8Ai96D7JGay5gDeUTx5wdpPgNvum9YtwA==";
     public-key = "key-name:BCVI3Cv9hr/AIveg+yRmsuYA3lE8ecHaT4Db7pvWLcA=";
@@ -16,8 +20,9 @@ import ./make-test-python.nix (
           openFirewall = true;
         };
         system.extraDependencies = [
-          pkgs.nix.debug
-          pkgs.nix.src
+          pkgs.gnumake.debug
+          pkgs.gnumake.src
+          pkgs.gnumake
           pkgs.sl
         ];
       };
@@ -32,11 +37,12 @@ import ./make-test-python.nix (
         trusted-public-keys = [ public-key ];
       };
       environment.systemPackages = [
+        pkgs.gnumake
         pkgs.valgrind
         pkgs.gdb
         (pkgs.writeShellScriptBin "wait_for_indexation" ''
           set -x
-          while debuginfod-find debuginfo /run/current-system/sw/bin/nix |& grep 'File too large'; do
+          while debuginfod-find debuginfo /run/current-system/sw/bin/make |& grep 'File too large'; do
             sleep 1;
           done
         '')
@@ -57,28 +63,26 @@ import ./make-test-python.nix (
 
       # nixseparatedebuginfod needs .drv to associate executable -> source
       # on regular systems this would be provided by nixos-rebuild
-      machine.succeed("nix-instantiate '<nixpkgs>' -A nix")
+      machine.succeed("nix-instantiate ${pkgs.path} -A gnumake")
 
       machine.succeed("timeout 600 wait_for_indexation")
 
       # test debuginfod-find
-      machine.succeed("debuginfod-find debuginfo /run/current-system/sw/bin/nix")
+      machine.succeed("debuginfod-find debuginfo /run/current-system/sw/bin/make")
 
       # test that gdb can fetch source
-      out = machine.succeed("gdb /run/current-system/sw/bin/nix --batch -x ${builtins.toFile "commands" ''
+      out = machine.succeed("gdb /run/current-system/sw/bin/make --batch -x ${builtins.toFile "commands" ''
         start
         l
       ''}")
       print(out)
-      assert 'int main(' in out
+      assert 'main (int argc, char **argv, char **envp)' in out
 
       # test that valgrind can display location information
-      # this relies on the fact that valgrind complains about nix
-      # libgc helps in this regard, and we also ask valgrind to show leak kinds
-      # which are usually false positives.
-      out = machine.succeed("valgrind --leak-check=full --show-leak-kinds=all nix-env --version 2>&1")
+      # we ask valgrind to show leak kinds which are usually false positives, so taht we get a source file report.
+      out = machine.succeed("valgrind --leak-check=full --show-leak-kinds=all make --version 2>&1")
       print(out)
-      assert 'main.cc' in out
+      assert 'main.c' in out
     '';
   }
 )
