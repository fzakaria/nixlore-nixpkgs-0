From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchgit: move sparseCheckout assertions to meta.problems
Date: Tue, 08 Dec 2026 18:44:38 +0000
Message-ID: <599529.patch.c777cb942924@nixpkgs.nixlore.dev>
In-Reply-To: <599529@nixpkgs.nixlore.dev>
References: <599529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599529/commits/c777cb942924e65f65357238e5374218fd955e15
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference finalAttrs in assertions without the sparseCheckoutText hack.
---
 pkgs/build-support/fetchgit/builder.sh  |  7 ++++-
 pkgs/build-support/fetchgit/default.nix | 34 +++++++++++++++++--------
 2 files changed, 29 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/fetchgit/builder.sh b/pkgs/build-support/fetchgit/builder.sh
index b4c2f67830b1..ed85c5fd4d5d 100644
--- a/pkgs/build-support/fetchgit/builder.sh
+++ b/pkgs/build-support/fetchgit/builder.sh
@@ -21,7 +21,12 @@ $SHELL $fetcher --builder --url "$url" --out "$out" --rev "$rev" --name "$name"
   ${deepClone:+--deepClone} \
   ${fetchSubmodules:+--fetch-submodules} \
   ${fetchTags:+--fetch-tags} \
-  ${sparseCheckoutText:+--sparse-checkout "$sparseCheckoutText"} \
+  ${sparseCheckout[*]:+--sparse-checkout "$(
+    # git-sparse-checkout(1) says:
+    # > When the --stdin option is provided, the directories or patterns are read
+    # > from standard in as a newline-delimited list instead of from the arguments.
+    concatStringsSep $'\n' sparseCheckout
+  )"} \
   ${nonConeMode:+--non-cone-mode} \
   ${branchName:+--branch-name "$branchName"} \
   ${rootDir:+--root-dir "$rootDir"}
diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 16e22b3e9e67..52caa8e651d9 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -178,17 +178,6 @@ lib.makeOverridable (
               default = lib.optional (finalAttrs.rootDir != "") finalAttrs.rootDir;
             in
             lib.defaultTo default sparseCheckout;
-          sparseCheckoutText =
-            # Changed to throw on 2023-06-04
-            assert (
-              lib.isList finalAttrs.sparseCheckout
-              || throw "Please provide directories/patterns for sparse checkout as a list of strings. Passing a (multi-line) string is not supported any more."
-            );
-            assert finalAttrs.nonConeMode -> (finalAttrs.sparseCheckout != [ ]);
-            # git-sparse-checkout(1) says:
-            # > When the --stdin option is provided, the directories or patterns are read
-            # > from standard in as a newline-delimited list instead of from the arguments.
-            builtins.concatStringsSep "\n" finalAttrs.sparseCheckout;
 
           inherit
             url
@@ -278,6 +267,29 @@ lib.makeOverridable (
                     "fetchgit's `leaveDotGit` argument must be `false` when `rootDir` is not empty."
                     + lib.optionalString (pos != null) " At ${pos.file}:${toString pos.line}";
                 };
+              ${
+                if finalAttrs.nonConeMode && finalAttrs.sparseCheckout == [ ] then
+                  "fetchgit-internal-nonConeMode-sparseCheckout"
+                else
+                  null
+              } =
+                {
+                  kind = "broken";
+                  message = "When opting in fetchgit's `nonConeMode`, the `sparseCheckout` list must not be empty.";
+                };
+              ${
+                if !lib.isList finalAttrs.sparseCheckout then "fetchgit-internal-sparseCheckout-isList" else null
+              } =
+                {
+                  kind = "broken";
+                  message =
+                    let
+                      happenToArgs = sparseCheckout != null && !lib.isList sparseCheckout;
+                      pos = if happenToArgs then lib.unsafeGetAttrPos "sparseCheckout" args else null;
+                    in
+                    "fetchgit's `sparseCheckout` argument must be null or a list of string. Passing a (multi-line) string is no longer supported."
+                    + lib.optionalString (pos != null) " At ${pos.file}:${toString pos.line}";
+                };
             };
           };
 
