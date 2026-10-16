From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebase-memory-mcp: 0.11.0 -> 0.12.1
Date: Fri, 16 Oct 2026 12:53:29 +0000
Message-ID: <574836.patch.af5ba05b4723@nixpkgs.nixlore.dev>
In-Reply-To: <574836@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836/commits/af5ba05b472365262e19f9f3e6b938cf53fecfbe
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DeusData/codebase-memory-mcp/compare/v0.11.0...v0.12.1

Do not globally interpose mimalloc on Linux: glibc-owned allocations can otherwise reach mi_free during startup and crash the process.

Assisted-by: OpenCode (GPT-5.6 Terra)
Co-authored-by: Gautier DI FOLCO <gautier.difolco@gmail.com>
---
 .../co/codebase-memory-mcp/package.nix        | 23 ++++++++++++++++---
 .../remove-install-update.diff                |  8 +++----
 2 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
index d5e33747a2a8..e2557358e71c 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/package.nix
+++ b/pkgs/by-name/co/codebase-memory-mcp/package.nix
@@ -6,17 +6,18 @@
   nodejs,
   npmHooks,
   stdenv,
+  versionCheckHook,
   zlib,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "codebase-memory-mcp";
-  version = "0.11.0";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "DeusData";
     repo = "codebase-memory-mcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6CrxqkyxfsSENQBAuS7hwZFgQX+4Ocxx0CH6eIeqw3E=";
+    hash = "sha256-qmLm6jALuPUh6+gSEmWzECWL7AC8HOHAbUHDpYOJlbs=";
   };
 
   patches = [
@@ -27,13 +28,19 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile.cbm \
       --replace-fail "npm ci &&" ""
 
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Keep mimalloc available through its direct API, without interposing on libc.
+      substituteInPlace Makefile.cbm \
+        --replace-fail 'ifneq ($(filter yes,$(IS_MINGW) $(IS_LINUX)),)' 'ifneq ($(filter yes,$(IS_MINGW)),)'
+    ''}
+
     patchShebangs scripts/embed-frontend.sh
   '';
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-    hash = "sha256-W3cajM1XXy19EgGSJyXsd00KncAm7v4afnnnHXIqlhc=";
+    hash = "sha256-MKXmiMUofKka1C1jwlm+Mq8X90cTMvipfTC3eX0iv60=";
   };
 
   npmRoot = "graph-ui";
@@ -43,6 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     npmHooks.npmConfigHook
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   buildInputs = [
     bash
     zlib
@@ -51,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  env = {
+    # Do not let onnxruntime-node fetch execution providers from NuGet.
+    ONNXRUNTIME_NODE_INSTALL = "skip";
+  };
+
   enableParallelBuilding = true;
 
   makefile = "Makefile.cbm";
@@ -65,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     install -Dm755 build/c/codebase-memory-mcp $out/bin/codebase-memory-mcp
+
     runHook postInstall
   '';
 
@@ -75,5 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gdifolco ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    broken = stdenv.hostPlatform.isMusl;
   };
 })
diff --git a/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff b/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
index 33a1ee498d25..4b2d6f4104c5 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
+++ b/pkgs/by-name/co/codebase-memory-mcp/remove-install-update.diff
@@ -1,7 +1,7 @@
 diff --git a/src/main.c b/src/main.c
 --- a/src/main.c
 +++ b/src/main.c
-@@ -1077,12 +1077,6 @@ static void print_help(void) {
+@@ -1127,12 +1127,6 @@ static void print_help(void) {
      printf("  codebase-memory-mcp cli [--quiet] [--progress] [--verbose] [--json] <tool> "
             "[args]\n");
      printf("                                      Run one tool locally, then exit\n");
@@ -9,14 +9,14 @@ diff --git a/src/main.c b/src/main.c
 -           "[--dir=<path>] [--skip-config]\n");
 -    printf("                                      [--clients=<tokens>]  Run "
 -           "'install --clients' to list tokens\n");
--    printf("  codebase-memory-mcp uninstall [-y|-n] [--dry-run]\n");
+-    printf("  codebase-memory-mcp uninstall [-y|-n] [--dry-run] [--delete-indexes]\n");
 -    printf("  codebase-memory-mcp update [-y|-n]\n");
      printf("  codebase-memory-mcp config <list|get|set|reset>\n");
      printf("  codebase-memory-mcp --version    Print version\n");
      printf("  codebase-memory-mcp --help       Print this help\n");
-@@ -1254,15 +1248,6 @@ static int handle_subcommand(int argc, char **argv, cbm_project_lock_manager_t *
+@@ -1308,15 +1302,6 @@ static int handle_subcommand(int argc, char **argv, cbm_project_lock_manager_t *
              cbm_mem_init(cbm_mem_ram_fraction_for_total(cbm_system_info().total_ram));
-             return cbm_cmd_hook_augment(argc - i - SKIP_ONE, argv + i + SKIP_ONE);
+             return cbm_test_impact_cli(argc - i - SKIP_ONE, argv + i + SKIP_ONE);
          }
 -        if (strcmp(argv[i], "install") == 0) {
 -            return cbm_cmd_install(argc - i - SKIP_ONE, argv + i + SKIP_ONE);
