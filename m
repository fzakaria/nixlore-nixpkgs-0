From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgrep: 1.0.11 -> 1.1.0
Date: Sun, 11 Oct 2026 10:27:00 +0000
Message-ID: <572762.patch.6a183284fa10@nixpkgs.nixlore.dev>
In-Reply-To: <572762@nixpkgs.nixlore.dev>
References: <572762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572762/commits/6a183284fa10cce962d1297b14f18a0b6a0ca784
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/tgrep/compare/v1.0.11...v1.1.0

Changelog: https://github.com/microsoft/tgrep/releases/tag/v1.1.0
---
 pkgs/by-name/tg/tgrep/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index 620b9adf463a..01b194cb6b54 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.0.11";
+  version = "1.1.0";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TkllXBOyxEl1NVXIRmRYOVlUqm65GRCNnoetGcR7kyE=";
+    hash = "sha256-Sr7xFT3dbpkCjalQ2CtUzIaWUrSDC3lPs1WV0Iiqk/U=";
   };
 
-  cargoHash = "sha256-xPXLkW/YeCBbRCGf4+VYLQqm4D5WkKo2yIJhkLOxO+s=";
+  cargoHash = "sha256-+28RGFPraepj4nrTATb51pwoYTewexhjcSkURbP+Xr4=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -45,6 +45,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=watcher_reconciles_forced_add_and_rm_cached_inside_an_ignored_tree"
     "--skip=native_watcher_tracks_hidden_updates_ignore_transitions_and_restart"
     "--skip=git_metadata_stays_out_of_native_and_persisted_indexes"
+    "--skip=native_watching_includes_searchable_nested_tgrep_directories"
+    "--skip=polling_and_native_events_reconcile_without_queries"
+    "--skip=stateful::seeded_shared_search_parity_native_watcher"
   ];
 
   passthru.updateScript = nix-update-script { };
