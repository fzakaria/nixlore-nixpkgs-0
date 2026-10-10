From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPnpmDeps: delete links folder from store
Date: Sat, 10 Oct 2026 19:30:04 +0000
Message-ID: <572579.patch.dba4f27b6e0b@nixpkgs.nixlore.dev>
In-Reply-To: <572579@nixpkgs.nixlore.dev>
References: <572579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572579/commits/dba4f27b6e0bde374749f614a506a00f315f1aaf
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like pnpm adds a links/ folder to the store path on darwin.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 84098fa4c65d..92b9fb1f0824 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -168,8 +168,9 @@ in
           fixupPhase = ''
             runHook preFixup
 
-            # Remove timestamp and sort the json files
-            rm -rf $storePath/{v3,v10,v11}/tmp
+            # Get rid of impure paths
+            rm -rf $storePath/{v3,v10,v11}/{tmp,projects,links}
+
             for f in $(find $storePath -name "*.json"); do
               jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
             done
@@ -192,10 +193,6 @@ in
               fi
             fi
 
-            # This folder contains symlinks to /build/source which we don't need
-            # since https://github.com/pnpm/pnpm/releases/tag/v10.27.0
-            rm -rf $storePath/{v3,v10,v11}/projects
-
             # Ensure consistent permissions
             # NOTE: For reasons not yet fully understood, pnpm might create files with
             # inconsistent permissions, for example inside the ubuntu-24.04
