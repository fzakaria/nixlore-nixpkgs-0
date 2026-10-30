From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchPnpmDeps: pin SQLite of the Node used by pnpm 11
Date: Fri, 30 Oct 2026 01:27:46 +0000
Message-ID: <580769.patch.4a0afecfc79c@nixpkgs.nixlore.dev>
In-Reply-To: <580769@nixpkgs.nixlore.dev>
References: <580769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580769/commits/4a0afecfc79c3354f52f477e59889546fc2f2a6f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm 11 writes its store index database through node:sqlite, which
links against the system SQLite. The SQLite 3.51.2 -> 3.53.3 backport
(#553231) changed the contents of this database. With
fetcherVersion = 3 the database is archived as is, so this broke
existing fetchPnpmDeps hashes.

For pnpm >= 11, rebuild Node against the pinned SQLite, which is used
by both pnpm and pnpm-fixup-state-db in the fetcher.

Not-cherry-picked-because: release-26.05 specific fix for the SQLite backport, master no longer supports fetcherVersion = 3 with pnpm 11
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../node/fetch-pnpm-deps/default.nix          | 25 ++++++++++++++++---
 .../node/fetch-pnpm-deps/sqlite.nix           |  7 +++---
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 764c76a63912..cb5e7695d295 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -55,8 +55,27 @@ in
 
       filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
 
+      # pnpm 11 writes its store index through `node:sqlite`, which links against the system SQLite.
+      # Rebuild Node with the pinned SQLite for pnpm and pnpm-fixup-state-db.
+      pnpm' =
+        if lib.versionAtLeast pnpm.version "11" then
+          pnpm.override {
+            nodejs-slim = pnpm.nodejs-slim.override {
+              callPackage =
+                fn: fnArgs:
+                callPackage fn (
+                  lib.optionalAttrs (lib.functionArgs (if lib.isFunction fn then fn else import fn) ? sqlite) {
+                    sqlite = sqlite';
+                  }
+                  // fnArgs
+                );
+            };
+          }
+        else
+          pnpm;
+
       pnpm-fixup-state-db' = pnpm-fixup-state-db.override {
-        inherit (pnpm) nodejs-slim;
+        inherit (pnpm') nodejs-slim;
       };
     in
     # pnpmWorkspace was deprecated, so throw if it's used.
@@ -87,8 +106,8 @@ in
               cacert
               jq
               moreutils
-              pnpm # from args
-              pnpm.nodejs-slim
+              pnpm' # from args
+              pnpm'.nodejs-slim
               pnpm-fixup-state-db'
               sqlite'
               writableTmpDirAsHomeHook
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/sqlite.nix b/pkgs/build-support/node/fetch-pnpm-deps/sqlite.nix
index dea5d10c64b5..444109b20b33 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/sqlite.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/sqlite.nix
@@ -5,9 +5,10 @@
   sqlite,
 }:
 
-# SQLite 3.53.0 changed the `.dump` output, BLOBs are written as `x'...'` instead of `X'...'`.
-# This ends up in the output of `fetchPnpmDeps` with `fetcherVersion >= 4`,
-# so bumping SQLite on release-26.05 broke existing hashes.
+# SQLite 3.53.0 changed both the raw database written through `node:sqlite`
+# (used by pnpm 11 for the store index, archived as is with `fetcherVersion = 3`)
+# and the `.dump` output (BLOBs as `x'...'` instead of `X'...'`, used with `fetcherVersion >= 4`).
+# Both end up in the output of `fetchPnpmDeps`, so bumping SQLite on release-26.05 broke existing hashes.
 # Pin the version that was used when those hashes were generated.
 # This is only used to produce the fetcher output, never at runtime.
 let
