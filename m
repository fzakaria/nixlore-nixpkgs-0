From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codebase-memory-mcp: 0.12.1 -> 0.13.0
Date: Thu, 10 Dec 2026 04:32:41 +0000
Message-ID: <600153.patch.bca976bcde0a@nixpkgs.nixlore.dev>
In-Reply-To: <600153@nixpkgs.nixlore.dev>
References: <600153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600153/commits/bca976bcde0ac280fe455e5805380c7734979191
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DeusData/codebase-memory-mcp/compare/v0.12.1...v0.13.0
---
 pkgs/by-name/co/codebase-memory-mcp/package.nix       |  6 +++---
 .../co/codebase-memory-mcp/remove-install-update.diff | 11 ++++++-----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
index e2557358e71c..beba4a792302 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/package.nix
+++ b/pkgs/by-name/co/codebase-memory-mcp/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "codebase-memory-mcp";
-  version = "0.12.1";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "DeusData";
     repo = "codebase-memory-mcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qmLm6jALuPUh6+gSEmWzECWL7AC8HOHAbUHDpYOJlbs=";
+    hash = "sha256-6CSD2sSnqUklUjlt4/u3oY30Dlm+H9P3w+xPY7FIiZQ=";
   };
 
   patches = [
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-    hash = "sha256-MKXmiMUofKka1C1jwlm+Mq8X90cTMvipfTC3eX0iv60=";
+    hash = "sha256-xTTcRqodgxO3lB7NhxEkQTfHxNbvg5yBGuo7nPO3HlE=";
   };
 
   npmRoot = "graph-ui";
diff --git a/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff b/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
index 4b2d6f4104c5..19eeed3b31b0 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
+++ b/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
@@ -1,20 +1,21 @@
 diff --git a/src/main.c b/src/main.c
+index 257c5cb2..781c5460 100644
 --- a/src/main.c
 +++ b/src/main.c
-@@ -1127,12 +1127,6 @@ static void print_help(void) {
+@@ -1141,12 +1141,6 @@ static void print_help(void) {
      printf("  codebase-memory-mcp cli [--quiet] [--progress] [--verbose] [--json] <tool> "
             "[args]\n");
      printf("                                      Run one tool locally, then exit\n");
 -    printf("  codebase-memory-mcp install [-y|-n] [--force] [--dry-run] "
--           "[--dir=<path>] [--skip-config]\n");
+-           "[--dir=<path>] [--skip-config] [--hooks|--no-hooks]\n");
 -    printf("                                      [--clients=<tokens>]  Run "
 -           "'install --clients' to list tokens\n");
 -    printf("  codebase-memory-mcp uninstall [-y|-n] [--dry-run] [--delete-indexes]\n");
 -    printf("  codebase-memory-mcp update [-y|-n]\n");
      printf("  codebase-memory-mcp config <list|get|set|reset>\n");
-     printf("  codebase-memory-mcp --version    Print version\n");
-     printf("  codebase-memory-mcp --help       Print this help\n");
-@@ -1308,15 +1302,6 @@ static int handle_subcommand(int argc, char **argv, cbm_project_lock_manager_t *
+     printf("  codebase-memory-mcp daemon <start|stop|status>\n");
+     printf("                                      start keeps a daemon warm: CLI calls skip\n");
+@@ -1333,15 +1327,6 @@ static int handle_subcommand(int argc, char **argv, cbm_project_lock_manager_t *
              cbm_mem_init(cbm_mem_ram_fraction_for_total(cbm_system_info().total_ram));
              return cbm_test_impact_cli(argc - i - SKIP_ONE, argv + i + SKIP_ONE);
          }
