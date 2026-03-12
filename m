From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitbutler: skip flaky pre_push husky hook test
Date: Thu, 12 Mar 2026 08:58:31 +0000
Message-ID: <499189.patch.75eda6a47a0c@nixpkgs.nixlore.dev>
In-Reply-To: <499189@nixpkgs.nixlore.dev>
References: <499189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499189/commits/75eda6a47a0c0d10a7357b8c1b9a1e2d2fa2d432
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook script used in this test does not consume stdin and can exit
before pre_push finishes writing the ref line, surfacing as EPIPE in
the sandbox where scheduling makes the race more likely. Skip it
alongside the other known-flaky tests so the build is reproducible.
---
 pkgs/by-name/gi/gitbutler/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index c3421e433870..835b7e19bded 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -131,6 +131,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "git_editor_takes_precedence"
     # FLAKY (try again): child exited unsuccessfully: ExitStatus(unix_wait_status(10752))
     "migrations_in_parallel_with_processes"
+    # FLAKY: Broken pipe (os error 32) - hook script doesn't consume stdin, races with writer
+    "pre_push_ignores_husky_core_hooks_path_when_disabled"
     # Archive at 'tests/fixtures/generated-archives/[...].tar' not found [..] Error: No such file or directory (os error 2)
     "merge_first_branch_into_gb_local_and_verify_rebase"
     "json_output_with_dangling_commits"
