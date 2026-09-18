From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildstream: re-enable tests fixed upstream
Date: Fri, 18 Sep 2026 22:23:02 +0000
Message-ID: <564730.patch.0dfb439b0e86@nixpkgs.nixlore.dev>
In-Reply-To: <564730@nixpkgs.nixlore.dev>
References: <564730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564730/commits/0dfb439b0e866a51741478dbe7a26b913ae934f9
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_fixed_cas_import, test_random_cas_import, and
test_source_pull_partial_fallback_fetch were previously disabled but
now pass cleanly against buildstream 2.8.0. Confirmed via a full
nix build .#buildstream -L test run.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/bu/buildstream/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 43f55b73362e..4fac8d5fdf28 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -92,18 +92,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Error loading project: project.conf [line 37 column 2]: Failed to load source-mirror plugin 'mirror': No package metadata was found for sample-plugins
     "test_source_mirror_plugin"
 
-    # AssertionError: assert '1a5528cad211...0bbe5ee314c14' == '2ccfee62a657...52dbc47203a88'
-    "test_fixed_cas_import"
-    "test_random_cas_import"
-
     # Runtime error: The FUSE stager child process unexpectedly died with exit code 2
     "test_patch_sources_cached_1"
     "test_patch_sources_cached_2"
     "test_source_cache_key"
     "test_custom_transform_source"
-
-    # Blob not found in the local CAS
-    "test_source_pull_partial_fallback_fetch"
   ];
 
   disabledTestPaths = [
