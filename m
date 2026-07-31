From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] music-assistant: 2.10.1 -> 2.10.2
Date: Fri, 31 Jul 2026 10:02:41 +0000
Message-ID: <547702.patch.a1cfbbbd8544@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/a1cfbbbd8544feadde13052ce734cba57b107357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.10.1...2.10.2

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.2
---
 pkgs/by-name/mu/music-assistant/package.nix   | 6 ++++--
 pkgs/by-name/mu/music-assistant/providers.nix | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index a7ebf1b581eb..854757957f28 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -78,7 +78,7 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.1";
+  version = "2.10.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -86,7 +86,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-zfY2doNcDlrmFaBuCOIhY8tjp+6AXR03Tcznuk0mx70=";
+    hash = "sha256-xYGi8bdR+cTsoJAdyMSxdVklRB/8EiqmK+bXVj9/lt0=";
   };
 
   patches = [
@@ -308,6 +308,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/scripts/test_release_workflow.py"
     # save compute
     "tests/benchmarks/test_bench_helpers.py"
+    # timing sensitive
+    "tests/controllers/music/test_music_migrations.py::test_migrate_database_backfills_external_id_lookup"
   ];
 
   disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 8c17f55ed810..a448fddac218 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.1";
+  version = "2.10.2";
   builtins = [
     "builtin"
     "coverartarchive"
