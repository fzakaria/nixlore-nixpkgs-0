From: =?utf-8?q?Sebasti=C3=A1n?= <sebastian@sebastian.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPnpmDeps: scope checkedAt cleanup to index/ only
Date: Thu, 19 Mar 2026 12:55:56 +0000
Message-ID: <501300.patch.fb940cda71e1@nixpkgs.nixlore.dev>
In-Reply-To: <501300@nixpkgs.nixlore.dev>
References: <501300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501300/commits/fb940cda71e187ab2bbbb61d0b0237c10961c8ee
X-GitHub-Login: sebastian-zm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixupPhase ran jq over all *.json files in the pnpm store,
including the links/ directory which contains actual npm package files.
Many packages ship tsconfig.json, .vscode/settings.json, etc. using
JSONC format (trailing commas, // comments) that jq rejects as invalid
strict JSON, causing builds to fail.

The checkedAt field we strip for reproducibility only appears in index/
metadata files. Scope the find to */index/* so package source files
in links/ are not touched.
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 529370d302d9..1c5888e27257 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -138,7 +138,11 @@ in
 
             # Remove timestamp and sort the json files
             rm -rf $storePath/{v3,v10}/tmp
-            for f in $(find $storePath -name "*.json"); do
+            # Exclude links/ which contains actual npm package files (e.g.
+            # tsconfig.json with JSONC trailing commas/comments) that jq cannot
+            # parse as strict JSON. All other *.json files are pnpm metadata
+            # that may contain checkedAt timestamps.
+            for f in $(find $storePath -not -path "*/links/*" -name "*.json"); do
               jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
             done
 
