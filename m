From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] fetchPnpmDeps: fix eval when overriding nodejs-slim with just nodejs_*
Date: Wed, 11 Nov 2026 09:16:00 +0000
Message-ID: <586630.patch.2774c9362207@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/2774c93622075262ca552a8c961a1ee4607942c8
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: this problem only exists on 26.05
---
 .../node/fetch-pnpm-deps/default.nix          | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index cb5e7695d295..87603e172442 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -57,19 +57,30 @@ in
 
       # pnpm 11 writes its store index through `node:sqlite`, which links against the system SQLite.
       # Rebuild Node with the pinned SQLite for pnpm and pnpm-fixup-state-db.
+      withPinnedSqlite =
+        nodejs:
+        if lib.functionArgs nodejs.override ? callPackage then
+          # if its called with with `nodejs-slim = nodejs-slim_*`
+          nodejs.override {
+            callPackage =
+              fn: fnArgs:
+              callPackage fn (
+                lib.optionalAttrs (lib.functionArgs (if lib.isFunction fn then fn else import fn) ? sqlite) {
+                  sqlite = sqlite';
+                }
+                // fnArgs
+              );
+          }
+        else
+          # if its called with with `nodejs-slim = nodejs_*`
+          nodejs.override (old: {
+            nodejs-slim = withPinnedSqlite old.nodejs-slim;
+          });
+
       pnpm' =
         if lib.versionAtLeast pnpm.version "11" then
           pnpm.override {
-            nodejs-slim = pnpm.nodejs-slim.override {
-              callPackage =
-                fn: fnArgs:
-                callPackage fn (
-                  lib.optionalAttrs (lib.functionArgs (if lib.isFunction fn then fn else import fn) ? sqlite) {
-                    sqlite = sqlite';
-                  }
-                  // fnArgs
-                );
-            };
+            nodejs-slim = withPinnedSqlite pnpm.nodejs-slim;
           }
         else
           pnpm;
