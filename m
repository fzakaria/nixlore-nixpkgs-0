From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "devShellTools.unstructuredDerivationInputEnv: Match passAsFile basename"
Date: Mon, 27 Oct 2025 08:19:11 +0000
Message-ID: <456122.patch.eac2dbd87a2b@nixpkgs.nixlore.dev>
In-Reply-To: <456122@nixpkgs.nixlore.dev>
References: <456122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456122/commits/eac2dbd87a2bb9f9ac91da1beaabae4a63ccb487
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1cf3103bcaf3b45aed2e8e0801f96207d2e98745.

The commit implemented a "nice to have" TODO, which ultimately causes
hash differences between Lix and Nix. We can't conditionally use the
`convertHash` builtin, because we don't have an alternative to produce
the same results.

(cherry picked from commit af6b831faf38f21b209b3293d33ff8b31e76456d)
---
 .../build-support/dev-shell-tools/default.nix | 21 ++-----------------
 .../dev-shell-tools/tests/default.nix         |  4 ----
 2 files changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/build-support/dev-shell-tools/default.nix b/pkgs/build-support/dev-shell-tools/default.nix
index 264b6a31f07a..9a0520229c35 100644
--- a/pkgs/build-support/dev-shell-tools/default.nix
+++ b/pkgs/build-support/dev-shell-tools/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  writeTextFile,
+  writeText,
 }:
 let
   inherit (builtins) typeOf;
@@ -36,24 +36,7 @@ rec {
           str = valueToString value;
         in
         if lib.elem name (drvAttrs.passAsFile or [ ]) then
-          let
-            nameHash =
-              if builtins ? convertHash then
-                builtins.convertHash {
-                  hash = "sha256:" + builtins.hashString "sha256" name;
-                  toHashFormat = "nix32";
-                }
-              else
-                builtins.hashString "sha256" name;
-            basename = ".attr-${nameHash}";
-          in
-          lib.nameValuePair "${name}Path" "${
-            writeTextFile {
-              name = "shell-passAsFile-${name}";
-              text = str;
-              destination = "/${basename}";
-            }
-          }/${basename}"
+          lib.nameValuePair "${name}Path" "${writeText "shell-passAsFile-${name}" str}"
         else
           lib.nameValuePair name str
       )
diff --git a/pkgs/build-support/dev-shell-tools/tests/default.nix b/pkgs/build-support/dev-shell-tools/tests/default.nix
index 074aa8462a7c..d1be8699b751 100644
--- a/pkgs/build-support/dev-shell-tools/tests/default.nix
+++ b/pkgs/build-support/dev-shell-tools/tests/default.nix
@@ -170,10 +170,6 @@ lib.recurseIntoAttrs {
             set -x
 
             diff $exampleBarPathString $barPath
-
-            ${lib.optionalString (builtins ? convertHash) ''
-              [[ "$(basename $exampleBarPathString)" = "$(basename $barPath)" ]]
-            ''}
           )
 
           ''${args:+fail "args should not be set by Nix. We don't expect it to and unstructuredDerivationInputEnv removes it."}
