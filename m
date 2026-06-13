From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ci:_npins_=E2=86=92_flake?=
Date: Sat, 13 Jun 2026 04:20:39 +0000
Message-ID: <531232.patch.0743023a0966@nixpkgs.nixlore.dev>
In-Reply-To: <531232@nixpkgs.nixlore.dev>
References: <531232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531232/commits/0743023a0966ca0e1f8a82f50be6cca97f5a1582
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use an empty flake to track ci's locked inputs.

Add `ci/inputs` to read the lockfile without relying on experimental
flake features, similar in principle to flake-compat.

Note: `ci/pinned.json` is not removed by this commit, as that'd lead to
extensive CI failures. It can be removed in a subsequent PR, after CI
workflows have been updated to use the new lockfile.

---

Flake lock file updates:

• Added input 'nixpkgs':
    'github:NixOS/nixpkgs/7d5589bbf421c7b6f4185371abe3c465b1b557e9?narHash=sha256-8emM5Z42GzMSLLvjJt7UkX1j2k2TKXQIS7FnPTfeHno%3D' (2026-09-25)
• Added input 'nixpkgs-26_05-darwin':
    'github:NixOS/nixpkgs/7486293a941f7b0ec123f0c431517027f705f60f?narHash=sha256-WQhNWIW3PPijuZexyl5Zf0tJuQ7sKt5C9WPXVO4pMuM%3D' (2026-09-24)
---
 .github/actions/checkout/action.yml | 36 ++++++++++++++++-------
 .github/workflows/eval.yml          | 39 +++++++++++++++----------
 .github/workflows/test.yml          |  4 +--
 ci/README.md                        |  2 +-
 ci/default.nix                      | 15 ++--------
 ci/flake.lock                       | 44 +++++++++++++++++++++++++++++
 ci/flake.nix                        | 13 +++++++++
 ci/github-script/prepare.ts         |  2 +-
 ci/inputs/default.nix               |  3 ++
 ci/inputs/read-inputs.nix           | 38 +++++++++++++++++++++++++
 ci/supportedVersions.nix            | 28 +++++++++++++-----
 ci/update-pinned.sh                 |  4 +--
 shell.nix                           | 22 ++++-----------
 13 files changed, 184 insertions(+), 66 deletions(-)
 create mode 100644 ci/flake.lock
 create mode 100644 ci/flake.nix
 create mode 100644 ci/inputs/default.nix
 create mode 100644 ci/inputs/read-inputs.nix

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index 60171fee28d4..ebba631737aa 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -8,7 +8,7 @@ inputs:
   target-as-trusted-at:
     description: "Whether and which SHA to checkout for the target commit in the ./nixpkgs/trusted folder."
   untrusted-pin-bump:
-    description: "Commit that bumps ci/pinned.json; when set, ./nixpkgs/untrusted and ./nixpkgs/untrusted-pinned are derived from this commit."
+    description: "Commit that bumps ci lockfile; when set, ./nixpkgs/untrusted and ./nixpkgs/untrusted-pinned are derived from this commit."
 
 runs:
   using: composite
@@ -55,12 +55,28 @@ runs:
           // same time no matter whether its 1, 2 or 3 commits at once.
           async function getPinnedSha(ref) {
             if (!ref) return undefined
-            const { content, encoding } = (await github.rest.repos.getContent({
-              ...context.repo,
-              path: 'ci/pinned.json',
-              ref,
-            })).data
-            const pinned = JSON.parse(Buffer.from(content, encoding).toString())
+
+            async function fetchJson(path) {
+              const { content, encoding } = (await github.rest.repos.getContent({
+                ...context.repo,
+                path,
+                ref,
+              })).data
+
+              return JSON.parse(Buffer.from(content, encoding).toString())
+            }
+
+            try {
+              const lock = await fetchJson('ci/flake.lock')
+              const node = lock.nodes[lock.nodes[lock.root].inputs.nixpkgs]
+              return node.locked.rev
+            } catch (err) {
+              if (err.status !== 404) throw err
+            }
+
+            // ci/flake.lock was added 2026-10-12, we can remove the 404-fallback ~2027-10-00
+            core.warning(`ci/flake.lock not found at ${ref}; falling back to ci/pinned.json`)
+            const pinned = await fetchJson('ci/pinned.json')
             return pinned.pins.nixpkgs.revision
           }
 
@@ -122,15 +138,15 @@ runs:
 
           // Apply pin bump to untrusted worktree
           if (pin_bump_sha) {
-            console.log('Fetching ci/pinned.json bump commit:', pin_bump_sha)
+            console.log('Fetching ci lockfile bump commit:', pin_bump_sha)
             await writeFile('pin-bump.patch', await getPinBumpDiff(pin_bump_sha))
 
-            console.log('Applying untrusted ci/pinned.json bump to ./nixpkgs/untrusted')
+            console.log('Applying untrusted ci lockfile bump to ./nixpkgs/untrusted')
             try {
               await run('git', '-C', join('nixpkgs', 'untrusted'), 'apply', '--3way', join('..', '..', 'pin-bump.patch'))
             } catch {
               core.setFailed([
-                `Failed to apply ci/pinned.json bump commit ${pin_bump_sha}.`,
+                `Failed to apply ci lockfile bump commit ${pin_bump_sha}.`,
                 `This commit does not apply cleanly onto the untrusted base ${process.env.MERGED_SHA}.`,
                 `Please rebase the PR or ensure the pin bump is standalone.`
               ].join(' '))
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 16a758aba5f9..cca4e815c55a 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -64,12 +64,13 @@ jobs:
           ref: ${{ inputs.mergedSha }}
           path: untrusted
           sparse-checkout: |
+            ci/flake.lock
             ci/pinned.json
-          # ci/pinned.json is only read as data by trusted/ci/supportedVersions.nix,
+          # Lockfiles are only read as data by trusted/ci/supportedVersions.nix,
           # so checking out the fork PR's merge commit is safe here.
           allow-unsafe-pr-checkout: true
 
-      - name: Find commit that touched ci/pinned.json
+      - name: Find commit that touched ci lockfile
         id: find-pinned-commit
         uses: actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3 # v9.0.0
         env:
@@ -92,7 +93,7 @@ jobs:
             })
 
             if(comparison.data.commits.length > 50) {
-              core.setFailed('Error: Too many commits in comparison, cannot reliably find pinned.json change.')
+              core.setFailed('Error: Too many commits in comparison, cannot reliably find ci lockfile change.')
               return
             }
 
@@ -104,7 +105,7 @@ jobs:
 
             await logRateLimit('before commit filtering')
 
-            // Filter commits that modified ci/pinned.json
+            // Filter commits that modified ci lockfile
             const commitsModifyingPinned = (
               await Promise.all(
                 comparison.data.commits.map(async (commit) => {
@@ -113,7 +114,7 @@ jobs:
                     ref: commit.sha,
                   })
                   const modifiesPinned = commitDetails.data.files?.some(
-                    (file) => file.filename === "ci/pinned.json"
+                    (file) => file.filename === "ci/flake.lock"
                   )
                   return modifiesPinned ? commit.sha : null
                 })
@@ -124,14 +125,14 @@ jobs:
 
             if (commitsModifyingPinned.length === 0) {
               // This should not happen as testVersions should only be true
-              // when ci/pinned.json was modified in the PR.
-              core.setFailed("Error: ci/pinned.json was not modified in this PR")
+              // when ci lockfile was modified in the PR.
+              core.setFailed("Error: ci lockfile was not modified in this PR")
               return
             } else if (commitsModifyingPinned.length > 1) {
               core.setFailed([
-                "Error: Multiple commits touch ci/pinned.json in this PR:",
+                "Error: Multiple commits touch ci lockfile in this PR:",
                 ...commitsModifyingPinned,
-                "Please ensure only a single commit modifies ci/pinned.json for accurate version matrix evaluation."
+                "Please ensure only a single commit modifies ci/flake.lock for accurate version matrix evaluation."
               ].join("\n"))
               return
             }
@@ -139,7 +140,7 @@ jobs:
             const ciPinBumpCommit = commitsModifyingPinned[0]
             core.setOutput("ciPinBumpCommit", ciPinBumpCommit)
             core.setOutput("ciPinBumpCommitShort", ciPinBumpCommit.substring(0, 7))
-            core.info(`Found pinned.json commit: ${ciPinBumpCommit}`)
+            core.info(`Found ci lockfile commit: ${ciPinBumpCommit}`)
 
       - name: Install Nix
         uses: cachix/install-nix-action@13d8dd58da0234aa297dedd986986ccb8e7f3e24 # v31.11.1
@@ -147,7 +148,15 @@ jobs:
       - name: Load supported versions
         id: versions
         run: |
-          echo "versions=$(trusted/ci/supportedVersions.nix --arg pinnedJson untrusted/ci/pinned.json)" >> "$GITHUB_OUTPUT"
+          # ci/flake.lock was added 2026-10-12, so pinned.json support can be removed ~2027-10-00
+          # TODO: remove the [ -d trusted/ci/inputs ] check once ci/inputs has propagated to supported branches
+          declare -a args=()
+          if [ -f untrusted/ci/flake.lock ] && [ -d trusted/ci/inputs ]; then
+            args+=(--arg flakeLock ./untrusted/ci/flake.lock)
+          else
+            args+=(--arg pinnedJson ./untrusted/ci/pinned.json)
+          fi
+          echo "versions=$(trusted/ci/supportedVersions.nix "${args[@]}")" >> "$GITHUB_OUTPUT"
 
   eval:
     runs-on: ubuntu-24.04-arm
@@ -159,7 +168,7 @@ jobs:
         system: ${{ fromJSON(inputs.systems) }}
         version:
           - "" # Default Eval triggering rebuild labels and such.
-          - ${{ fromJSON(needs.versions.outputs.versions || '[]') }} # Only for ci/pinned.json updates.
+          - ${{ fromJSON(needs.versions.outputs.versions || '[]') }} # Only for ci lockfile updates.
     # Failures for versioned Evals will be collected in a separate job below
     # to not interrupt main Eval's compare step.
     continue-on-error: ${{ matrix.version != '' }}
@@ -407,7 +416,7 @@ jobs:
             const ciPinBumpCommit = process.env.CI_PIN_BUMP_COMMIT
 
             core.summary.addHeading('Lix/Nix version comparison')
-            core.summary.addRaw(`\n*Evaluated at commit: \`${ciPinBumpCommit}\` (commit that modified ci/pinned.json)*\n`, true)
+            core.summary.addRaw(`\n*Evaluated at commit: \`${ciPinBumpCommit}\` (commit that modified ci lockfile)*\n`, true)
             core.summary.addTable(
               [].concat(
                 [
@@ -440,9 +449,9 @@ jobs:
                           core.setFailed(
                             `${version} on ${system} has changed outpaths!\n` +
                               `Note: This indicates that commit ${ciPinBumpCommit} ` +
-                              `(which modified ci/pinned.json) also contains other ` +
+                              `(which modified ci lockfile) also contains other ` +
                               `changes affecting package outputs. ` +
-                              `Please ensure ci/pinned.json is updated in a standalone commit.`
+                              `Please ensure ci/flake.lock is updated in a standalone commit.`
                           )
                           return { data: ':x:' }
                         }
diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 7d1f1681caa4..e9d60e3f0930 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -66,7 +66,7 @@ jobs:
               'ci/github-script/package-lock.json',
               'ci/github-script/supportedBranches.ts',
               'ci/github-script/supportedSystems.ts',
-              'ci/pinned.json',
+              'ci/flake.lock',
               'pkgs/top-level/release-supported-systems.json',
             ].includes(file))) core.setOutput('merge-group', true)
 
@@ -95,7 +95,7 @@ jobs:
               'ci/github-script/supportedBranches.ts',
               'ci/github-script/supportedSystems.ts',
               'ci/github-script/withRateLimit.ts',
-              'ci/pinned.json',
+              'ci/flake.lock',
               'pkgs/top-level/release-supported-systems.json',
             ].includes(file) || file.startsWith('ci/github-script/reminders/'))) core.setOutput('pr', true)
 
diff --git a/ci/README.md b/ci/README.md
index aa0a99f79168..ae829042f89d 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -6,7 +6,7 @@ This is in contrast with [`maintainers/scripts`](../maintainers/scripts) which i
 ## Pinned Nixpkgs
 
 CI may need certain packages from Nixpkgs.
-In order to ensure that the needed packages are generally available without building, [`pinned.json`](./pinned.json) contains a pinned Nixpkgs version tested by Hydra.
+In order to ensure that the needed packages are generally available without building, [`ci`'s flake](./flake.nix) provides a pinned Nixpkgs version tested by Hydra.
 
 Run [`update-pinned.sh`](./update-pinned.sh) to update it.
 
diff --git a/ci/default.nix b/ci/default.nix
index 06fa75bbc38f..68508c81362c 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -1,23 +1,14 @@
 let
-  pinned = (builtins.fromJSON (builtins.readFile ./pinned.json)).pins;
+  inputs = import ./inputs;
 in
 {
   system ? builtins.currentSystem,
 
-  nixpkgs ? null,
+  nixpkgs ? inputs.nixpkgs,
   nixPath ? "nixVersions.latest",
 }:
 let
-  nixpkgs' =
-    if nixpkgs == null then
-      fetchTarball {
-        inherit (pinned.nixpkgs) url;
-        sha256 = pinned.nixpkgs.hash;
-      }
-    else
-      nixpkgs;
-
-  pkgs = import nixpkgs' {
+  pkgs = import nixpkgs {
     inherit system;
     # Nixpkgs generally — and CI specifically — do not use aliases,
     # because we want to ensure they are not load-bearing.
diff --git a/ci/flake.lock b/ci/flake.lock
new file mode 100644
index 000000000000..114cdd9cc01e
--- /dev/null
+++ b/ci/flake.lock
@@ -0,0 +1,44 @@
+{
+  "nodes": {
+    "nixpkgs": {
+      "locked": {
+        "lastModified": 1790299684,
+        "narHash": "sha256-8emM5Z42GzMSLLvjJt7UkX1j2k2TKXQIS7FnPTfeHno=",
+        "owner": "NixOS",
+        "repo": "nixpkgs",
+        "rev": "7d5589bbf421c7b6f4185371abe3c465b1b557e9",
+        "type": "github"
+      },
+      "original": {
+        "owner": "NixOS",
+        "ref": "nixpkgs-unstable",
+        "repo": "nixpkgs",
+        "type": "github"
+      }
+    },
+    "nixpkgs-26_05-darwin": {
+      "locked": {
+        "lastModified": 1790291545,
+        "narHash": "sha256-WQhNWIW3PPijuZexyl5Zf0tJuQ7sKt5C9WPXVO4pMuM=",
+        "owner": "NixOS",
+        "repo": "nixpkgs",
+        "rev": "7486293a941f7b0ec123f0c431517027f705f60f",
+        "type": "github"
+      },
+      "original": {
+        "owner": "NixOS",
+        "ref": "nixpkgs-26.05-darwin",
+        "repo": "nixpkgs",
+        "type": "github"
+      }
+    },
+    "root": {
+      "inputs": {
+        "nixpkgs": "nixpkgs",
+        "nixpkgs-26_05-darwin": "nixpkgs-26_05-darwin"
+      }
+    }
+  },
+  "root": "root",
+  "version": 7
+}
diff --git a/ci/flake.nix b/ci/flake.nix
new file mode 100644
index 000000000000..c295ce82212d
--- /dev/null
+++ b/ci/flake.nix
@@ -0,0 +1,13 @@
+{
+  description = "Nixpkgs CI locked inputs";
+
+  inputs = {
+    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
+    "nixpkgs-26_05-darwin".url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
+  };
+
+  nixConfig.commit-lock-file-summary = "ci/flake: update inputs";
+
+  # This flake is only used for its inputs
+  outputs = inputs: { };
+}
diff --git a/ci/github-script/prepare.ts b/ci/github-script/prepare.ts
index be08c09ee525..937fc1022176 100644
--- a/ci/github-script/prepare.ts
+++ b/ci/github-script/prepare.ts
@@ -248,7 +248,7 @@ export default async ({
     ).map((file) => file.filename)
 
     const touched = []
-    if (files.includes('ci/pinned.json')) touched.push('pinned')
+    if (files.includes('ci/flake.lock')) touched.push('pinned')
     core.setOutput('touched', touched)
 
     return
diff --git a/ci/inputs/default.nix b/ci/inputs/default.nix
new file mode 100644
index 000000000000..b74e84dd34e6
--- /dev/null
+++ b/ci/inputs/default.nix
@@ -0,0 +1,3 @@
+# This file provides access to the CI-locked flake inputs, without evaluating the flake.
+# Instead, it directly imports the JSON lockfile and returns the root node's inputs.
+import ./read-inputs.nix ../flake.lock
diff --git a/ci/inputs/read-inputs.nix b/ci/inputs/read-inputs.nix
new file mode 100644
index 000000000000..15e9286b3a9b
--- /dev/null
+++ b/ci/inputs/read-inputs.nix
@@ -0,0 +1,38 @@
+let
+  # The `fetchTree` primop is experimental, so provide a compatible fallback
+  fetchNode =
+    builtins.fetchTree or (
+      info:
+      if info.type == "github" then
+        {
+          inherit (info) rev narHash lastModified;
+          outPath = fetchTarball {
+            url = "https://api.${info.host or "github.com"}/repos/${info.owner}/${info.repo}/tarball/${info.rev}";
+            sha256 = info.narHash;
+          };
+        }
+      else if info.type == "tarball" then
+        {
+          outPath = fetchTarball {
+            inherit (info) url;
+            sha256 = info.narHash;
+          };
+        }
+      else if info.type == "path" then
+        {
+          outPath = builtins.path {
+            path = info.path;
+            sha256 = info.narHash;
+          };
+          inherit (info) narHash;
+        }
+      else
+        throw "nixpkgs-ci: unsupported input type '${info.type}'"
+    );
+in
+
+lockfile:
+let
+  lock = builtins.fromJSON (builtins.readFile lockfile);
+in
+builtins.mapAttrs (_: node: fetchNode lock.nodes.${node}.locked) lock.nodes.${lock.root}.inputs
diff --git a/ci/supportedVersions.nix b/ci/supportedVersions.nix
index 77f6f7dd1475..e6c0653264a3 100755
--- a/ci/supportedVersions.nix
+++ b/ci/supportedVersions.nix
@@ -1,14 +1,28 @@
 #!/usr/bin/env -S nix-instantiate --eval --strict --json --arg unused true
 # Unused argument to trigger nix-instantiate calling this function with the default arguments.
-{
-  pinnedJson ? ./pinned.json,
+args@{
+  # ci/inputs was added 2026-10-12, pinnedJson support can be removed ~2027-08-00
+  pinnedJson ? null,
+  flakeLock ? null,
+  nixpkgs ? inputs.nixpkgs,
+  inputs ? (
+    if args ? pinnedJson then
+      let
+        pinned = builtins.fromJSON (builtins.readFile pinnedJson);
+      in
+      {
+        nixpkgs = fetchTarball {
+          inherit (pinned.pins.nixpkgs) url;
+          sha256 = pinned.pins.nixpkgs.hash;
+        };
+      }
+    else if args ? flakeLock then
+      import ./inputs/read-inputs.nix flakeLock
+    else
+      import ./inputs
+  ),
 }:
 let
-  pinned = (builtins.fromJSON (builtins.readFile pinnedJson)).pins;
-  nixpkgs = fetchTarball {
-    inherit (pinned.nixpkgs) url;
-    sha256 = pinned.nixpkgs.hash;
-  };
   pkgs = import nixpkgs {
     config.allowAliases = false;
   };
diff --git a/ci/update-pinned.sh b/ci/update-pinned.sh
index 51c99b0da98d..959c6c7f6a3a 100755
--- a/ci/update-pinned.sh
+++ b/ci/update-pinned.sh
@@ -5,5 +5,5 @@ set -euo pipefail
 
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
-npins --lock-file pinned.json upgrade
-npins --lock-file pinned.json update
+nix --extra-experimental-features 'nix-command flakes' \
+  flake update --commit-lock-file
diff --git a/shell.nix b/shell.nix
index e16b9caa950f..d496262d482d 100644
--- a/shell.nix
+++ b/shell.nix
@@ -18,32 +18,22 @@
     # TODO: remove after 26.05 support ends.
     if system == "x86_64-darwin" && (builtins.readFile ./.version) == "26.05" then
       let
-        pinned = (builtins.fromJSON (builtins.readFile ./ci/pinned.json)).pins;
+        inputs = import ./ci/inputs;
         warn = builtins.warn or (import ./lib).warn;
 
-        inherit (pinned."nixpkgs-26.05-darwin")
-          url
-          hash
-          revision
-          branch
-          ;
-
         withWarning = warn (toString [
-          "The currently pinned Nixpkgs (${pinned.nixpkgs.revision}) does not support ${system},"
-          "using revision (${revision}) from ${branch}."
+          "The currently pinned Nixpkgs (${inputs.nixpkgs.rev}) does not support ${system},"
+          "using revision (${inputs.nixpkgs-26_05-darwin.rev}) from nixpkgs-26.05-darwin."
           "You may experience some differences to CI."
         ]);
       in
-      withWarning fetchTarball {
-        inherit url;
-        sha256 = hash;
-      }
+      withWarning inputs.nixpkgs-26_05-darwin
     else
       null
   ),
-}:
+}@args:
 let
-  inherit (import ./ci { inherit nixpkgs system; }) pkgs fmt;
+  inherit (import ./ci args) pkgs fmt;
 
   # For `nix-shell -A hello`
   curPkgs = removeAttrs (import ./. { inherit system; }) [
