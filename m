From: "Ismail Kattakath" <8927166+ismailkattakath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importNpmLock.npmConfigHook: remove hidden lockfile
Date: Fri, 04 Dec 2026 09:03:46 +0000
Message-ID: <597427.patch.80a7f2387603@nixpkgs.nixlore.dev>
In-Reply-To: <597427@nixpkgs.nixlore.dev>
References: <597427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597427/commits/80a7f23876035484fbd4aad815085bf368760dc3
X-GitHub-Login: ismailkattakath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../node/import-npm-lock/hooks/npm-config-hook.sh            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
index 35c3a2061d4b..81f8349cbf19 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
@@ -54,6 +54,11 @@ npmConfigHook() {
     # Canonicalize symlinks from relative paths to the Nix store.
     node @canonicalizeSymlinksScript@ @storePrefix@
 
+    # Remove npm's hidden lockfile for closure size reductions.
+    # It records the store path of every dependency tarball as "resolved".
+    # npm treats it as an optional cache and regenerates it from node_modules.
+    rm -f node_modules/.package-lock.json
+
     # Revert to pre-patched package.json/package-lock.json for closure size reductions
     mv .package.json.orig package.json
     if test -f ".package-lock.json.orig"; then
