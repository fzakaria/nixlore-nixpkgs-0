From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebase-memory-mcp: 0.10.8 -> 0.11.0
Date: Wed, 16 Sep 2026 08:09:37 +0000
Message-ID: <563807.patch.887925ef11bd@nixpkgs.nixlore.dev>
In-Reply-To: <563807@nixpkgs.nixlore.dev>
References: <563807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563807/commits/887925ef11bdcdf82c9b71d61e9dcf408cf15bd0
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DeusData/codebase-memory-mcp/compare/v0.10.8...v0.11.0
---
 pkgs/by-name/co/codebase-memory-mcp/package.nix        |  6 +++---
 .../co/codebase-memory-mcp/remove-install-update.diff  | 10 ++++++----
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
index a6483ec03a50..d5e33747a2a8 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/package.nix
+++ b/pkgs/by-name/co/codebase-memory-mcp/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "codebase-memory-mcp";
-  version = "0.10.8";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "DeusData";
     repo = "codebase-memory-mcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lPuayLN6W31zQ45UTQehP+tmoo/UrQJuRsJzi1wZ9Tg=";
+    hash = "sha256-6CrxqkyxfsSENQBAuS7hwZFgQX+4Ocxx0CH6eIeqw3E=";
   };
 
   patches = [
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-    hash = "sha256-cDwGJi8M/t7eTHVKu6TzW7L9OUAQgB+0c+fiTgPn7cE=";
+    hash = "sha256-W3cajM1XXy19EgGSJyXsd00KncAm7v4afnnnHXIqlhc=";
   };
 
   npmRoot = "graph-ui";
diff --git a/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff b/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
index f168f9e1ce9f..33a1ee498d25 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
+++ b/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
@@ -1,18 +1,20 @@
 diff --git a/src/main.c b/src/main.c
 --- a/src/main.c
 +++ b/src/main.c
-@@ -894,10 +894,6 @@ static void print_help(void) {
-     printf("  codebase-memory-mcp              Run MCP server on stdio\n");
-     printf("  codebase-memory-mcp cli [--progress] [--json] <tool> [args]\n");
+@@ -1077,12 +1077,6 @@ static void print_help(void) {
+     printf("  codebase-memory-mcp cli [--quiet] [--progress] [--verbose] [--json] <tool> "
+            "[args]\n");
      printf("                                      Run one tool locally, then exit\n");
 -    printf("  codebase-memory-mcp install [-y|-n] [--force] [--dry-run] "
 -           "[--dir=<path>] [--skip-config]\n");
+-    printf("                                      [--clients=<tokens>]  Run "
+-           "'install --clients' to list tokens\n");
 -    printf("  codebase-memory-mcp uninstall [-y|-n] [--dry-run]\n");
 -    printf("  codebase-memory-mcp update [-y|-n]\n");
      printf("  codebase-memory-mcp config <list|get|set|reset>\n");
      printf("  codebase-memory-mcp --version    Print version\n");
      printf("  codebase-memory-mcp --help       Print this help\n");
-@@ -1063,15 +1059,6 @@ static int handle_subcommand(int argc, char **argv, cbm_project_lock_manager_t
+@@ -1254,15 +1248,6 @@ static int handle_subcommand(int argc, char **argv, cbm_project_lock_manager_t *
              cbm_mem_init(cbm_mem_ram_fraction_for_total(cbm_system_info().total_ram));
              return cbm_cmd_hook_augment(argc - i - SKIP_ONE, argv + i + SKIP_ONE);
          }
