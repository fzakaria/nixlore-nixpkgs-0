From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers/scripts/get-maintainer-pings-between: drop
Date: Fri, 17 Oct 2025 14:54:35 +0000
Message-ID: <452953.patch.a343dfc6098b@nixpkgs.nixlore.dev>
In-Reply-To: <452953@nixpkgs.nixlore.dev>
References: <452953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452953/commits/a343dfc6098bf05b9ed482a8515ee82e5b853565
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been broken for months, since all the interface to `ci/eval`
changed. Nobody noticed, so nobody is using it.

(cherry picked from commit 44e4c1ba9f7521ab1ffcd04691677c3a306897ef)
---
 ci/eval/compare/default.nix                   |  2 -
 ci/eval/compare/maintainers.nix               |  3 +-
 .../scripts/get-maintainer-pings-between.sh   | 78 -------------------
 3 files changed, 1 insertion(+), 82 deletions(-)
 delete mode 100755 maintainers/scripts/get-maintainer-pings-between.sh

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 3a025a0238f6..d0820618a0a0 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -49,7 +49,6 @@ in
   combinedDir,
   touchedFilesJson,
   githubAuthorId,
-  byName ? false,
 }:
 let
   # Usually we expect a derivation, but when evaluating in multiple separate steps, we pass
@@ -171,7 +170,6 @@ let
     changedattrs = lib.attrNames (lib.groupBy (a: a.name) changedPackagePlatformAttrs);
     changedpathsjson = touchedFilesJson;
     removedattrs = lib.attrNames (lib.groupBy (a: a.name) removedPackagePlatformAttrs);
-    inherit byName;
   };
 in
 runCommand "compare"
diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index c3caf7403784..4a33c47962df 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -5,7 +5,6 @@
   changedattrs,
   changedpathsjson,
   removedattrs,
-  byName ? false,
 }:
 let
   pkgs = import ../../.. {
@@ -89,7 +88,7 @@ let
     }) pkg.maintainers
   ) attrsWithModifiedFiles;
 
-  byMaintainer = lib.groupBy (ping: toString ping.${if byName then "github" else "id"}) listToPing;
+  byMaintainer = lib.groupBy (ping: toString ping.id) listToPing;
 
   packagesPerMaintainer = lib.attrsets.mapAttrs (
     maintainer: packages: map (pkg: pkg.packageName) packages
diff --git a/maintainers/scripts/get-maintainer-pings-between.sh b/maintainers/scripts/get-maintainer-pings-between.sh
deleted file mode 100755
index 4b6d7ff78052..000000000000
--- a/maintainers/scripts/get-maintainer-pings-between.sh
+++ /dev/null
@@ -1,78 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p git jq
-
-# Outputs a list of maintainers that would be pinged across two nixpkgs revisions.
-# Authors:
-#  Morgan Jones (@numinit)
-#  Tristan Ross (@RossComputerGuy)
-
-set -euo pipefail
-
-if [ $# -lt 2 ]; then
-    echo "Usage: $0 <rev-from> <rev-to>" >&2
-    exit 1
-fi
-
-repo="$(git rev-parse --show-toplevel)"
-system="$(nix-instantiate --eval --expr builtins.currentSystem)"
-rev1="$(git -C "$repo" rev-parse "$1")"
-rev2="$(git -C "$repo" rev-parse "$2")"
-
-echo "Touched files:" >&2
-git -C "$repo" diff --name-only "$rev1" "$rev2" \
-    | jq --raw-input --slurp 'split("\n")[:-1]' | tee "$TMPDIR/touched-files.json" >&2
-
-# Runs an eval in the given worktree, outputting the path to $TMPDIR/$1.path.
-# $1: The revision SHA.
-eval_in_worktree() (
-    mkdir -p .worktree
-    local rev="$1"
-    local tree=".worktree/$rev"
-    if [ ! -d "$tree" ]; then
-        git -C "$repo" worktree add -f -d "$tree" "$rev" >&2
-    fi
-    cd "$tree"
-
-    local workdir="$TMPDIR/$rev"
-    rm -rf "$workdir"
-    mkdir -p "$workdir"
-
-    nix-build ci -A eval.attrpathsSuperset -o "$workdir/paths" >&2
-    mkdir -p "$workdir/intermediates"
-    nix-build ci -A eval.singleSystem \
-        --arg evalSystem "$system" \
-        --arg attrpathFile "$workdir/paths/paths.json" \
-        --arg chunkSize ${CHUNK_SIZE:-10000} \
-        -o "$workdir/intermediates/.intermediate-1" >&2
-
-    # eval.combine nix-build needs a directory, not a symlink
-    cp -RL "$workdir/intermediates/.intermediate-1" "$workdir/intermediates/intermediate-1"
-    chmod -R +w "$workdir/intermediates/intermediate-1"
-    rm -rf "$workdir/intermediates/.intermediate-1"
-
-    nix-build ci -A eval.combine \
-        --arg resultsDir "$workdir/intermediates" \
-        -o "$workdir/result" >&2
-)
-
-eval_in_worktree "$rev1" &
-pid1=$!
-eval_in_worktree "$rev2" &
-pid2=$!
-
-wait $pid1
-wait $pid2
-
-path1="$TMPDIR/$rev1"
-path2="$TMPDIR/$rev2"
-
-# Use the repo this script was executed in to get accurate maintainer info
-nix-build "$repo/ci" -A eval.compare \
-    --arg beforeResultDir "$path1/result" \
-    --arg afterResultDir "$path2/result" \
-    --arg touchedFilesJson "$TMPDIR/touched-files.json" \
-    --arg byName true \
-    -o comparison
-
-echo "Pinged maintainers (check $repo/comparison for more details)" >&2
-jq < comparison/maintainers.json
