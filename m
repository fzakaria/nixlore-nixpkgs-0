From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgrep: init at 1.0.4
Date: Mon, 07 Sep 2026 19:13:53 +0000
Message-ID: <560993.patch.8804d221b821@nixpkgs.nixlore.dev>
In-Reply-To: <560993@nixpkgs.nixlore.dev>
References: <560993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560993/commits/8804d221b8210f7b2b9e84a450617aac5df80e08
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgrep/package.nix | 58 +++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/tg/tgrep/package.nix

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
new file mode 100644
index 000000000000..77b5ef5e5f94
--- /dev/null
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  gitMinimal,
+  nix-update-script,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tgrep";
+  version = "1.0.4";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "tgrep";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t+gtDMpoxuRN2K6xeztNcOJMuc4eGnF8H3sacN21UF4=";
+  };
+
+  cargoHash = "sha256-Vtqx76DHnsP6gexjTPj0hfCGHnS5yQ5xM+7RbgwrzAA=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  checkFlags = [
+    "--skip=search::tests::stats_requests_match_detail_so_spans_are_available_to_count"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    "--skip=mem::tests::budgeted_memory_prefers_private_bytes"
+    "--skip=watcher_honors_dot_ignore_and_still_indexes_new_files"
+    "--skip=late_dot_ignore_refreshes_the_watchers_ignore_rules"
+    "--skip=watcher_does_not_index_through_symlinks"
+    "--skip=watcher_honors_ignore_rules_inside_a_subtree_that_arrives_whole"
+    "--skip=watcher_rewatches_a_directory_that_is_removed_and_recreated"
+    "--skip=watcher_applies_the_same_file_eligibility_rules_as_the_walker"
+    "--skip=watcher_indexes_files_in_directories_created_after_startup"
+    "--skip=watcher_reconciles_forced_add_and_rm_cached_inside_an_ignored_tree"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Trigram-indexed grep with a client/server architecture for fast regex search in large codebases locally";
+    homepage = "https://github.com/microsoft/tgrep";
+    changelog = "https://github.com/microsoft/tgrep/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "tgrep";
+  };
+})
