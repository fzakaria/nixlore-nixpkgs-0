From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] {ci/eval,release}: migrate supported systems to `top-level`
Date: Thu, 05 Mar 2026 23:38:23 +0000
Message-ID: <497020.patch.3d7b32ab752f@nixpkgs.nixlore.dev>
In-Reply-To: <497020@nixpkgs.nixlore.dev>
References: <497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497020/commits/3d7b32ab752f4729fddb846a261d61bcd18f167c
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The supported systems can differ across release branches. The original
file is kept until the GitHub CI is migrated.

(cherry picked from commit 24d5ac84b356cf9c3fa0e9028b946b82dfeb1c9a)
---
 ci/eval/README.md                             | 4 ++--
 ci/eval/default.nix                           | 5 +++--
 ci/eval/outpaths.nix                          | 4 +++-
 pkgs/top-level/release-haskell.nix            | 2 +-
 pkgs/top-level/release-supported-systems.json | 6 ++++++
 pkgs/top-level/release.nix                    | 2 +-
 6 files changed, 16 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/top-level/release-supported-systems.json

diff --git a/ci/eval/README.md b/ci/eval/README.md
index 1cbb400552c7..bd35f79760ac 100644
--- a/ci/eval/README.md
+++ b/ci/eval/README.md
@@ -10,14 +10,14 @@ nix-build ci -A eval.baseline
 
 The two most important arguments are:
 - `--arg evalSystems`: The set of systems for which `nixpkgs` should be evaluated.
-  Defaults to the four official platforms (`x86_64-linux`, `aarch64-linux`, `x86_64-darwin` and `aarch64-darwin`).
+  Defaults to the [supported systems](../../pkgs/top-level/release-supported-systems.json) for the branch.
   Example: `--arg evalSystems '["x86_64-linux" "aarch64-darwin"]'`
 - `--arg quickTest`: Enables testing a single chunk of the current system only for quick iteration.
   Example: `--arg quickTest true`
 
 The following arguments can be used to fine-tune performance:
 - `--max-jobs`: The maximum number of derivations to run at the same time.
-  Only each [supported system](../supportedSystems.json) gets a separate derivation, so it doesn't make sense to set this higher than that number.
+  Only each supported system gets a separate derivation, so it doesn't make sense to set this higher than that number.
 - `--cores`: The number of cores to use for each job.
   Recommended to set this to the amount of cores on your system divided by `--max-jobs`.
 - `--arg chunkSize`: The number of attributes that are evaluated simultaneously on a single core.
diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index b8d3d3224a04..7c0a2e9f3139 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -38,7 +38,6 @@ let
       fileset = unions (
         map (lib.path.append ../..) [
           ".version"
-          "ci/supportedSystems.json"
           "ci/eval/attrpaths.nix"
           "ci/eval/chunk.nix"
           "ci/eval/outpaths.nix"
@@ -53,7 +52,9 @@ let
       );
     };
 
-  supportedSystems = builtins.fromJSON (builtins.readFile ../supportedSystems.json);
+  supportedSystems = builtins.fromJSON (
+    builtins.readFile ../../pkgs/top-level/release-supported-systems.json
+  );
 
   attrpathsSuperset =
     {
diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
index 1668708719d5..6c29ff403b47 100755
--- a/ci/eval/outpaths.nix
+++ b/ci/eval/outpaths.nix
@@ -10,7 +10,9 @@
   attrNamesOnly ? false,
 
   # Set this to `null` to build for builtins.currentSystem only
-  systems ? builtins.fromJSON (builtins.readFile ../supportedSystems.json),
+  systems ? builtins.fromJSON (
+    builtins.readFile (path + "/pkgs/top-level/release-supported-systems.json")
+  ),
 
   # Customize the config used to evaluate nixpkgs
   extraNixpkgsConfig ? { },
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 2fc2fd113afc..cb11482c0ef3 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -10,7 +10,7 @@
   $ hydra-eval-jobs -I . pkgs/top-level/release-haskell.nix
 */
 {
-  supportedSystems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),
+  supportedSystems ? builtins.fromJSON (builtins.readFile ./release-supported-systems.json),
 }:
 
 let
diff --git a/pkgs/top-level/release-supported-systems.json b/pkgs/top-level/release-supported-systems.json
new file mode 100644
index 000000000000..44c18f1abf0e
--- /dev/null
+++ b/pkgs/top-level/release-supported-systems.json
@@ -0,0 +1,6 @@
+[
+  "aarch64-linux",
+  "aarch64-darwin",
+  "x86_64-linux",
+  "x86_64-darwin"
+]
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 4d1873b88ef3..37c6923a597b 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -19,7 +19,7 @@
   system ? builtins.currentSystem,
   officialRelease ? false,
   # The platform doubles for which we build Nixpkgs.
-  supportedSystems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),
+  supportedSystems ? builtins.fromJSON (builtins.readFile ./release-supported-systems.json),
   # The platform triples for which we build bootstrap tools.
   bootstrapConfigs ? [
     "arm64-apple-darwin"
