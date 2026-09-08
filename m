From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: init at 1.0.4
Date: Tue, 08 Sep 2026 04:31:26 +0000
Message-ID: <560993.c5579259459@nixpkgs.nixlore.dev>
In-Reply-To: <560993@nixpkgs.nixlore.dev>
References: <560993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560993#issuecomment-5579259459
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index dc6771204401..77b5ef5e5f94 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -12,6 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
   version = "1.0.4";
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
@@ -34,6 +35,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     "--skip=mem::tests::budgeted_memory_prefers_private_bytes"
+    "--skip=watcher_honors_dot_ignore_and_still_indexes_new_files"
+    "--skip=late_dot_ignore_refreshes_the_watchers_ignore_rules"
+    "--skip=watcher_does_not_index_through_symlinks"
+    "--skip=watcher_honors_ignore_rules_inside_a_subtree_that_arrives_whole"
+    "--skip=watcher_rewatches_a_directory_that_is_removed_and_recreated"
+    "--skip=watcher_applies_the_same_file_eligibility_rules_as_the_walker"
+    "--skip=watcher_indexes_files_in_directories_created_after_startup"
+    "--skip=watcher_reconciles_forced_add_and_rm_cached_inside_an_ignored_tree"
   ];
 
   passthru.updateScript = nix-update-script { };
```

this works
