From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] import-cargo-lock: optimize eval performance when allowBuiltinFetchGit
Date: Wed, 22 Oct 2025 04:43:55 +0000
Message-ID: <454440.patch.9aee392a231d@nixpkgs.nixlore.dev>
In-Reply-To: <454440@nixpkgs.nixlore.dev>
References: <454440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454440/commits/9aee392a231d1936bd7913ea2ed7cc326a61f3ab
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Eval performance was very poor on some projects when using allowBuiltinFetchGit.

Nix seems to do some expensive operation on teh FS every time `builtins.fetchGit` is called, even when it is called with the same arguments multiple times.

This leads to a massive performance overhead if a cargo lock contains many dependencies referring to the same git url.

This change introduces a workaround for the issue, by deduplicating all the possible git fetcher calls to be done.
---
 pkgs/build-support/rust/import-cargo-lock.nix | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index eb0fe6e36355..1359c0ad3eee 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -77,6 +77,8 @@ let
   # being evaluated otherwise, since there could be no git dependencies.
   depCrates = builtins.deepSeq gitShaOutputHash (map mkCrate depPackages);
 
+  gitDepPackages = builtins.filter (pkg: lib.hasPrefix "git+" pkg.source) depPackages;
+
   # Map package name + version to git commit SHA for packages with a git source.
   namesGitShas = builtins.listToAttrs (
     map nameGitSha (builtins.filter (pkg: lib.hasPrefix "git+" pkg.source) depPackages)
@@ -92,6 +94,30 @@ let
       value = gitParts.sha;
     };
 
+  # Build a mapping for all the individual git repos that need to be fetched
+  # in case allowBuiltinFetchGit is true.
+  # This works around an issue where evaluating builtins.fetchGit is quite expensive as
+  # nix does some checks on the git repository each time.
+  # This significantly improves evaluation performance, as nix otherwise
+  # encounters the same URLs many times and is not smart enough to deduplicate
+  # some of its work.
+  bultinGitFetched = builtins.listToAttrs (builtins.map builtinGitFetch gitDepPackages);
+
+  builtinGitFetch =
+    pkg:
+    let
+      gitParts = parseGit pkg.source;
+    in
+    {
+      name = "${pkg.source}";
+      value = builtins.fetchGit {
+        inherit (gitParts) url;
+        rev = gitParts.sha;
+        shallow = true;
+        submodules = true;
+      };
+    };
+
   # Convert the attrset provided through the `outputHashes` argument to a
   # a mapping from git commit SHA -> output hash.
   #
@@ -188,12 +214,7 @@ let
               sha256 = gitShaOutputHash.${gitParts.sha};
             }
           else if allowBuiltinFetchGit then
-            fetchGit {
-              inherit (gitParts) url;
-              rev = gitParts.sha;
-              shallow = true;
-              submodules = true;
-            }
+            bultinGitFetched."${pkg.source}"
           else
             missingHash;
       in
