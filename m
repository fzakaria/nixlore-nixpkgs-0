From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] top-level/by-name-overlay: build packageFiles with one listToAttrs
Date: Tue, 03 Nov 2026 17:31:42 +0000
Message-ID: <582757.patch.bcb56bb77cf9@nixpkgs.nixlore.dev>
In-Reply-To: <582757@nixpkgs.nixlore.dev>
References: <582757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582757/commits/bcb56bb77cf9424d46e75d8bf703a746beddcc10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mergeAttrsList` merges the ~760 per-shard attribute sets pairwise, so
each of the ~22k package entries is copied once per level of the merge
tree, about ten times. Collect name-value pairs instead and build the
set with a single `listToAttrs`. The resulting name -> package.nix
mapping is identical.

`packageFiles` is computed once per evaluation, so this is a fixed
saving that matters most for small evaluations. For
`(import ./. { }).hello.drvPath`:

    gc.totalBytes     41120192 -> 39951728  (-2.8%)
    sets.bytes        24867480 -> 22784280  (-8.4%)
    envs.bytes         1475320 ->  1780712
    list.bytes          332144 ->   865136
    nrThunks            157513 ->   177439
    nrFunctionCalls      56969 ->    76056
    wall time (hyperfine, 30 runs)  203.9 ms -> 204.1 ms (σ ≈ 4 ms)
    peak RSS                        111.7 MiB -> 109.9 MiB

The thunks and calls are the per-package name-value pairs, which
`listToAttrs` forces up front; the per-shard `mapAttrs` it replaces
deferred that work, but its result was then copied by every merge.
The cost of applying the overlay to each package set is unchanged.

`builtins.zipAttrsWith` merges in a single pass too and allocates even
less, but costs ~25 ms more CPU per evaluation.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit b6b6e6c981220e56c17f9f206733b32acac7faac)
---
 pkgs/top-level/by-name-overlay.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index e0248906ba5f..21bc24c32ff3 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -10,13 +10,15 @@ let
   lib = import ../../lib;
 
   inherit (builtins)
+    attrNames
+    concatLists
+    listToAttrs
     readDir
     ;
 
   inherit (lib.attrsets)
     mapAttrs
     mapAttrsToList
-    mergeAttrsList
     ;
 
   inherit (lib.trivial)
@@ -25,8 +27,8 @@ let
 in
 baseDirectory:
 let
-  # Package files for a single shard
-  # Type: String -> String -> AttrsOf Path
+  # Package files for a single shard, as name-value pairs
+  # Type: String -> String -> [ { name :: String; value :: Path; } ]
   namesForShard =
     shard: type:
     if type != "directory" then
@@ -36,16 +38,19 @@ let
       # - Ensure that README.md is the only file, throwing a better error message if that's not the case.
       #   However this would make for a poor code architecture, because one type of error would have to be duplicated in the validity checks and here.
       # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
-      { }
+      [ ]
     else
-      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
-        readDir (baseDirectory + "/${shard}")
-      );
+      map (name: {
+        inherit name;
+        value = baseDirectory + "/${shard}/${name}/package.nix";
+      }) (attrNames (readDir (baseDirectory + "/${shard}")));
 
   # The attribute set mapping names to the package files defining them
   # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
   # if the overlay has to be applied multiple times
-  packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
+  # A single `listToAttrs` allocates less than merging per-shard attribute sets with `mergeAttrsList`,
+  # which copies every package's entry once per level of its merge tree.
+  packageFiles = listToAttrs (concatLists (mapAttrsToList namesForShard (readDir baseDirectory)));
 in
 self:
 let
