From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/eval/compare: Fix wrong Nixpkgs being used
Date: Fri, 13 Mar 2026 22:46:40 +0000
Message-ID: <499698.patch.1cff0beb3bba@nixpkgs.nixlore.dev>
In-Reply-To: <499698@nixpkgs.nixlore.dev>
References: <499698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499698/commits/1cff0beb3bba53ab0d872bd52810f9ebde300828
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/488014#issuecomment-4009775318
and https://github.com/NixOS/nixpkgs/issues/497110

(cherry picked from commit ca6ce52e6a2991753c2d63c2e96d3cf0c91fd07f)
---
 ci/eval/compare/default.nix     | 4 +++-
 ci/eval/compare/maintainers.nix | 9 +++++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index ed1129d75f2e..1717911f5c52 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -158,8 +158,10 @@ let
       }
     );
 
+  getMaintainers = callPackage ./maintainers.nix { };
+
   inherit
-    (callPackage ./maintainers.nix {
+    (getMaintainers {
       affectedAttrPaths = map (a: a.packagePath) (
         convertToPackagePlatformAttrs (diffAttrs.changed ++ diffAttrs.removed)
       );
diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index 903e42f733f6..0594d13e8b7a 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -11,6 +11,12 @@
 #   nix-instantiate --eval --strict --json test.nix -A result | jq
 #
 # Empty list as an output means success
+
+# Dependencies coming from the CI-pinned Nixpkgs
+{
+  lib,
+}:
+# Function arguments
 {
   # Files that were changed
   # Type: ListOf (Nixpkgs-root-relative path)
@@ -18,7 +24,7 @@
   # Attributes whose value was affected by the change
   # Type: ListOf (ListOf String)
   affectedAttrPaths,
-
+  # Nixpkgs used to check maintainers. Customisable for testing
   pkgs ? import ../../.. {
     system = "x86_64-linux";
     # We should never try to ping maintainers through package aliases, this can only lead to errors.
@@ -27,7 +33,6 @@
     config.allowAliases = false;
     overlays = [ ];
   },
-  lib,
 }:
 let
   nixpkgsRoot = toString ../../.. + "/";
