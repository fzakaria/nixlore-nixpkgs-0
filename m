From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 13:03:40 +0000
Message-ID: <441204.patch.c8407c959a0e@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204/commits/c8407c959a0e49a50dcb111b13a3dfed3d0cfdac
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This script populates `excluded.yaml`, which allows hackage2nix to skip
generating expressions for many old packages.

The script uses a very simple logic right now. Any packages that is both
broken and has not been updated for 5 years on hackage, is filtered out
entirely. An exception is made for packages which are listed in the
current Stackage snapshot as well - these are kept, otherwise
hackage2nix will complain, because it can't deal with the constraints on
these packages.

This does not look at reverse dependencies, so will very likely in
changes to hackage-packages.nix, where some packages that are still left
in the set are passed `null` for their removed dependencies. I'd argue
that this is not a problem per se: These packages were transitively
broken before and would now fail to build because of *missing*
dependencies if anyone tried to resurrect them. As part of fixing these
packages, the contributor would have to fix that dependency anyway,
they'd now need to remove it from the exclusion list to do so.

Not considering reverse dependencies makes the logic considerably
simpler.

Another thing this does not consider is when an already excluded package
is resurrected on hackage, i.e. gets a new upload. This is left out for
now on purpose - should we hit these cases more often, we can still
write a script to automate removal from this list as well.
---
 maintainers/scripts/haskell/exclude.nu        | 43 +++++++++++++++++++
 .../haskell/regenerate-hackage-packages.sh    |  3 +-
 .../configuration-hackage2nix/excluded.json   |  7 +++
 .../haskell-modules/initial-packages.nix      | 11 ++++-
 4 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100755 maintainers/scripts/haskell/exclude.nu
 create mode 100644 pkgs/development/haskell-modules/configuration-hackage2nix/excluded.json

diff --git a/maintainers/scripts/haskell/exclude.nu b/maintainers/scripts/haskell/exclude.nu
new file mode 100755
index 000000000000..0d5d796afe3d
--- /dev/null
+++ b/maintainers/scripts/haskell/exclude.nu
@@ -0,0 +1,43 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i nu -p nushell flock gnused -I nixpkgs=.
+
+# This script will add all packages that match the following criteria to the exclusion list:
+#   - Is either marked directly or transitively broken.
+#   - Has not been updated on hackage in the last 5 years.
+#   - Is not listed in the Stackage snapshot.
+# hackage2nix will not create expressions for excluded packages.
+
+use std log
+
+let broken_config = "pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml"
+let transitive_broken_config = "pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml"
+let stackage_config = "pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml"
+let excluded_config = "pkgs/development/haskell-modules/configuration-hackage2nix/excluded.json"
+
+def main [] {
+    let broken = $broken_config | open | get broken-packages
+    let transitive_broken = $transitive_broken_config | open | get dont-distribute-packages
+    let stackage = $stackage_config | open | get default-package-overrides | parse "{name} {constraint}"
+
+    $broken ++ $transitive_broken
+    | where ($it not-in $stackage.name)
+    | par-each {|package|
+        try {
+            let updated = http get $"https://hackage.haskell.org/package/($package)/upload-time" | into datetime
+            if $updated < ("5 years ago" | date from-human) {
+                log info $"($package): last updated at ($updated)"
+                # This is not efficient at all, but will:
+                #   - keep comments in broken.yaml
+                #   - allow to cancel the script at any time without losing progress
+                ^flock -x $broken_config -c $"sed -i -e '/^  - ($package) /d' ($broken_config)"
+                ^flock -x $transitive_broken_config -c $"sed -i -e '/^ - ($package)$/d' ($transitive_broken_config)"
+                ^flock -x $excluded_config -c $"sed -i -e '/"__insert-target-for-script__"/a\\    "($package)",' ($excluded_config)"
+            }
+        } catch {|err|
+            # "Network failure" happens for 404 responses, for example for versioned attributes like aeson_1_5_6_0
+            log warning $"($package): ($err.msg)"
+        }
+    }
+
+    ^treefmt $excluded_config
+}
diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
index d2c5c25c65f8..9fec94d1ceb6 100755
--- a/maintainers/scripts/haskell/regenerate-hackage-packages.sh
+++ b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
@@ -77,7 +77,8 @@ run_hackage2nix() {
    --config "$config_dir/main.yaml" \
    --config "$config_dir/stackage.yaml" \
    --config "$config_dir/broken.yaml" \
-   --config "$config_dir/transitive-broken.yaml"
+   --config "$config_dir/transitive-broken.yaml" \
+   --config "$config_dir/excluded.json"
 }
 
 echo "Obtaining Hackage data …"
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/excluded.json b/pkgs/development/haskell-modules/configuration-hackage2nix/excluded.json
new file mode 100644
index 000000000000..0a2bc951de51
--- /dev/null
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/excluded.json
@@ -0,0 +1,7 @@
+{
+  "excluded-packages": [
+    "# keep-sorted start case=no skip_lines=1 ",
+    "__insert-target-for-script__",
+    "# keep-sorted end"
+  ]
+}
diff --git a/pkgs/development/haskell-modules/initial-packages.nix b/pkgs/development/haskell-modules/initial-packages.nix
index e114980043bf..08190a320ca2 100644
--- a/pkgs/development/haskell-modules/initial-packages.nix
+++ b/pkgs/development/haskell-modules/initial-packages.nix
@@ -1,6 +1,15 @@
+let
+  excluded =
+    (builtins.fromJSON (builtins.readFile ./configuration-hackage2nix/excluded.json)).excluded-packages;
+in
 args@{
   pkgs,
   lib,
   callPackage,
 }:
-self: (import ./hackage-packages.nix args self)
+self:
+(import ./hackage-packages.nix args self)
+// lib.genAttrs excluded (name: {
+  type = "error";
+  meta = throw "The hackage package '${name}' was excluded from the hackage2nix configuration. Remove the exclusion and regenerate the package set to use it.";
+})
