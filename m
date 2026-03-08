From: "Nadja Yang" <git@njy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] leanPackages: init at 4.28.0
Date: Sun, 08 Mar 2026 16:32:36 +0000
Message-ID: <497946.patch.84206e18a3e9@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946/commits/84206e18a3e959616861aaf5d71649556d1bcca5
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lean 4 package set providing the mathlib dependency tree:
batteries, aesop, Qq, proofwidgets, plausible, LeanSearchClient,
Cli, importGraph, and mathlib itself.

All lockstep packages are versioned with lean4.  ProofWidgets and
LeanSearchClient follow their own versioning, pinned via mathlib's
lake-manifest.json.

Includes update.sh which updates all packages to match the lean4
version in nixpkgs, with a dependency-set check to detect upstream
changes.
---
 pkgs/development/lean-modules/Cli/default.nix | 26 ++++++
 .../lean-modules/LeanSearchClient/default.nix | 33 ++++++++
 pkgs/development/lean-modules/Qq/default.nix  | 26 ++++++
 .../lean-modules/aesop/default.nix            | 28 +++++++
 .../lean-modules/batteries/default.nix        | 26 ++++++
 .../lean-modules/importGraph/default.nix      | 28 +++++++
 .../lean-modules/mathlib/default.nix          | 42 ++++++++++
 .../lean-modules/plausible/default.nix        | 26 ++++++
 .../lean-modules/proofwidgets/default.nix     | 68 +++++++++++++++
 pkgs/development/lean-modules/update.sh       | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/lean-packages.nix              | 45 ++++++++++
 12 files changed, 433 insertions(+)
 create mode 100644 pkgs/development/lean-modules/Cli/default.nix
 create mode 100644 pkgs/development/lean-modules/LeanSearchClient/default.nix
 create mode 100644 pkgs/development/lean-modules/Qq/default.nix
 create mode 100644 pkgs/development/lean-modules/aesop/default.nix
 create mode 100644 pkgs/development/lean-modules/batteries/default.nix
 create mode 100644 pkgs/development/lean-modules/importGraph/default.nix
 create mode 100644 pkgs/development/lean-modules/mathlib/default.nix
 create mode 100644 pkgs/development/lean-modules/plausible/default.nix
 create mode 100644 pkgs/development/lean-modules/proofwidgets/default.nix
 create mode 100755 pkgs/development/lean-modules/update.sh
 create mode 100644 pkgs/top-level/lean-packages.nix

diff --git a/pkgs/development/lean-modules/Cli/default.nix b/pkgs/development/lean-modules/Cli/default.nix
new file mode 100644
index 000000000000..0177c09973db
--- /dev/null
+++ b/pkgs/development/lean-modules/Cli/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+}:
+
+buildLakePackage {
+  pname = "lean4-cli";
+  version = "4.28.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "lean4-cli";
+    tag = "v4.28.0";
+    hash = "sha256-9nX+dozmDAaVb5uKWL14zbILr7aqbVerTyPcN12Niw4=";
+  };
+
+  leanPackageName = "Cli";
+
+  meta = {
+    description = "Command-line argument parser for Lean 4";
+    homepage = "https://github.com/leanprover/lean4-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/LeanSearchClient/default.nix b/pkgs/development/lean-modules/LeanSearchClient/default.nix
new file mode 100644
index 000000000000..bce5fe166814
--- /dev/null
+++ b/pkgs/development/lean-modules/LeanSearchClient/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+}:
+
+buildLakePackage {
+  pname = "lean4-LeanSearchClient";
+  # No lockstep tags; version pinned by mathlib's lake-manifest.json.
+  version = "0-unstable-2026-02-12";
+
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "LeanSearchClient";
+    rev = "c5d5b8fe6e5158def25cd28eb94e4141ad97c843";
+    hash = "sha256-L2aAwn3OeRLVt/VccLdBS0ogqmIIKAwnz94PpAOhaRc=";
+  };
+
+  leanPackageName = "LeanSearchClient";
+
+  # Upstream lean-toolchain lags behind; remove it so the
+  # buildLakePackage toolchain check does not reject this package.
+  postPatch = ''
+    rm -f lean-toolchain
+  '';
+
+  meta = {
+    description = "Lean 4 client for LeanSearch and Moogle proof search";
+    homepage = "https://github.com/leanprover-community/LeanSearchClient";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/Qq/default.nix b/pkgs/development/lean-modules/Qq/default.nix
new file mode 100644
index 000000000000..6939b121939c
--- /dev/null
+++ b/pkgs/development/lean-modules/Qq/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+}:
+
+buildLakePackage {
+  pname = "lean4-Qq";
+  version = "4.28.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "quote4";
+    tag = "v4.28.0";
+    hash = "sha256-BRrSdDJQAsgM/NeSL2FODCez/8zEffjDRWUToGlKDNQ=";
+  };
+
+  leanPackageName = "Qq";
+
+  meta = {
+    description = "Lean 4 compile-time quote and antiquote macros for metaprogramming";
+    homepage = "https://github.com/leanprover-community/quote4";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/aesop/default.nix b/pkgs/development/lean-modules/aesop/default.nix
new file mode 100644
index 000000000000..e60651dbe2a0
--- /dev/null
+++ b/pkgs/development/lean-modules/aesop/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+  batteries,
+}:
+
+buildLakePackage {
+  pname = "lean4-aesop";
+  version = "4.28.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "aesop";
+    tag = "v4.28.0";
+    hash = "sha256-KeP46qtEf4/lgi4iCVuYIQbazufTR4luTbsuia9JkK4=";
+  };
+
+  leanPackageName = "aesop";
+  leanDeps = [ batteries ];
+
+  meta = {
+    description = "White-box automation for Lean 4";
+    homepage = "https://github.com/leanprover-community/aesop";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/batteries/default.nix b/pkgs/development/lean-modules/batteries/default.nix
new file mode 100644
index 000000000000..af0b8623e1c6
--- /dev/null
+++ b/pkgs/development/lean-modules/batteries/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+}:
+
+buildLakePackage {
+  pname = "lean4-batteries";
+  version = "4.28.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "batteries";
+    tag = "v4.28.0";
+    hash = "sha256-3N1MCFsg5UiwBCMAhDK7WwIowMNnhjlFgAsm0UPtGKc=";
+  };
+
+  leanPackageName = "batteries";
+
+  meta = {
+    description = "The batteries-included extended library for Lean 4";
+    homepage = "https://github.com/leanprover-community/batteries";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/importGraph/default.nix b/pkgs/development/lean-modules/importGraph/default.nix
new file mode 100644
index 000000000000..50a91b3c819f
--- /dev/null
+++ b/pkgs/development/lean-modules/importGraph/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+  Cli,
+}:
+
+buildLakePackage {
+  pname = "lean4-importGraph";
+  version = "4.28.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "import-graph";
+    tag = "v4.28.0";
+    hash = "sha256-fZS8bFQjV7eLZCJwD+SVRzmCcCthrl+PO8vL8U8AOYs=";
+  };
+
+  leanPackageName = "importGraph";
+  leanDeps = [ Cli ];
+
+  meta = {
+    description = "Tools to analyse and visualise Lean 4 import structures";
+    homepage = "https://github.com/leanprover-community/import-graph";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
new file mode 100644
index 000000000000..475f40e7d9b0
--- /dev/null
+++ b/pkgs/development/lean-modules/mathlib/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+  batteries,
+  aesop,
+  Qq,
+  proofwidgets,
+  plausible,
+  LeanSearchClient,
+  importGraph,
+}:
+
+buildLakePackage {
+  pname = "lean4-mathlib";
+  version = "4.28.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "mathlib4";
+    tag = "v4.28.0";
+    hash = "sha256-7kR0WvEDey5kEdqKKVEO/JgQd1VyB6a+zwPvIV5E5Pg=";
+  };
+
+  leanPackageName = "mathlib";
+  leanDeps = [
+    batteries
+    aesop
+    Qq
+    proofwidgets
+    plausible
+    LeanSearchClient
+    importGraph
+  ];
+
+  meta = {
+    description = "Mathematical library for Lean 4";
+    homepage = "https://github.com/leanprover-community/mathlib4";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/plausible/default.nix b/pkgs/development/lean-modules/plausible/default.nix
new file mode 100644
index 000000000000..dc61bca2c751
--- /dev/null
+++ b/pkgs/development/lean-modules/plausible/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+}:
+
+buildLakePackage {
+  pname = "lean4-plausible";
+  version = "4.28.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "plausible";
+    tag = "v4.28.0";
+    hash = "sha256-xuOfeoRPt5L0Rk4fEJPIi1A0aoNIkC1fsh5yeIx5bFI=";
+  };
+
+  leanPackageName = "plausible";
+
+  meta = {
+    description = "Property-based testing framework for Lean 4";
+    homepage = "https://github.com/leanprover-community/plausible";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/proofwidgets/default.nix b/pkgs/development/lean-modules/proofwidgets/default.nix
new file mode 100644
index 000000000000..c026f0c62bcc
--- /dev/null
+++ b/pkgs/development/lean-modules/proofwidgets/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildLakePackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+}:
+
+let
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "ProofWidgets4";
+    tag = "v0.0.87";
+    hash = "sha256-qXEqNfwUBPnxAtLRkBZTBFhrM4JYl43gLo/PM6HOG7o=";
+  };
+in
+
+buildLakePackage {
+  pname = "lean4-proofwidgets";
+  version = "0.0.87";
+
+  inherit src;
+
+  leanPackageName = "proofwidgets";
+
+  # ProofWidgets has no Lean dependencies (lake-manifest.json packages = []).
+  lakeHash = null;
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  # Pre-fetched npm dependencies for the TypeScript widget build
+  # (npm/rollup in widget/).  npmConfigHook installs these offline.
+  npmDeps = fetchNpmDeps {
+    name = "lean4-proofwidgets-npm-deps";
+    inherit src;
+    sourceRoot = "source/widget";
+    hash = "sha256-CzBRrreOSytquZ/xFHPlY8r+lz5Bg9Zk9ienRhc8SiY=";
+  };
+  npmRoot = "widget";
+
+  # Lake's widgetJsAll target runs `npm clean-install` which wipes
+  # node_modules and the patched shebangs that npmConfigHook applied.
+  # Wrap npm to skip ci/clean-install (deps already installed) while
+  # passing `npm run build` through — same pattern as llama-cpp/evcc.
+  postConfigure = ''
+    local realNpm
+    realNpm="$(type -P npm)"
+    mkdir -p "$TMPDIR/npm-wrap"
+    cat > "$TMPDIR/npm-wrap/npm" <<WRAPPER
+    #!/bin/sh
+    case "\$1" in ci|clean-install) exit 0 ;; esac
+    exec "$realNpm" "\$@"
+    WRAPPER
+    chmod +x "$TMPDIR/npm-wrap/npm"
+    export PATH="$TMPDIR/npm-wrap:$PATH"
+  '';
+
+  meta = {
+    description = "Interactive UI framework for Lean 4 proof assistants";
+    homepage = "https://github.com/leanprover-community/ProofWidgets4";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+}
diff --git a/pkgs/development/lean-modules/update.sh b/pkgs/development/lean-modules/update.sh
new file mode 100755
index 000000000000..a02e52d6775f
--- /dev/null
+++ b/pkgs/development/lean-modules/update.sh
@@ -0,0 +1,83 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update common-updater-scripts curl jq
+
+# Update all leanPackages to match the lean4 version in nixpkgs.
+#
+# All mathlib-ecosystem packages (batteries, aesop, Qq, plausible,
+# importGraph, Cli, mathlib) release with the same version tag as
+# lean4 (lockstep versioning).  ProofWidgets and LeanSearchClient
+# have their own versioning; the correct versions are read from
+# mathlib's lake-manifest.json at the matching lean4 tag.
+#
+# This script only prefetches source hashes — it does not build
+# anything.  Output is a summary suitable for commit messages.
+#
+# Usage:
+#   ./pkgs/development/lean-modules/update.sh
+
+set -euo pipefail
+
+lean4_version=$(nix eval --raw .#lean4.version)
+
+# Snapshot current versions for diffing.
+old_lockstep=$(nix eval --raw .#leanPackages.mathlib.version 2>/dev/null || echo "")
+old_pw=$(nix eval --raw .#leanPackages.proofwidgets.version 2>/dev/null || echo "")
+old_lsc=$(nix eval --raw .#leanPackages.LeanSearchClient.version 2>/dev/null || echo "")
+
+manifest=$(curl -sL "https://raw.githubusercontent.com/leanprover-community/mathlib4/v${lean4_version}/lake-manifest.json")
+
+# Verify that mathlib's dependency set matches what we package.
+# If mathlib adds or removes a dep, this script needs manual updating.
+known_deps="Cli LeanSearchClient Qq aesop batteries importGraph plausible proofwidgets"
+manifest_deps=$(echo "$manifest" | jq -r '[.packages[].name] | sort | join(" ")')
+if [ "$manifest_deps" != "$known_deps" ]; then
+  echo "ERROR: mathlib dependency set has changed" >&2
+  echo "  expected: $known_deps" >&2
+  echo "  got:      $manifest_deps" >&2
+  exit 1
+fi
+
+pw_version=$(echo "$manifest" | jq -r '.packages[] | select(.name == "proofwidgets") | .inputRev' | sed 's/^v//')
+
+lsc_rev=$(echo "$manifest" | jq -r '.packages[] | select(.name == "LeanSearchClient") | .rev')
+lsc_date=$(curl -sL "https://api.github.com/repos/leanprover-community/LeanSearchClient/commits/$lsc_rev" | jq -r '.commit.committer.date[:10]')
+lsc_version="0-unstable-$lsc_date"
+
+# Leaf packages (no leanDeps).
+nix-update leanPackages.batteries        --version="$lean4_version"
+nix-update leanPackages.Qq               --version="$lean4_version"
+nix-update leanPackages.plausible        --version="$lean4_version"
+nix-update leanPackages.Cli              --version="$lean4_version"
+nix-update leanPackages.proofwidgets     --version="$pw_version"
+
+# LeanSearchClient has no lockstep tags; pin to the exact rev mathlib uses.
+update-source-version leanPackages.LeanSearchClient "$lsc_version" \
+  --rev="$lsc_rev"
+
+# Packages with leanDeps.
+nix-update leanPackages.aesop            --version="$lean4_version"
+nix-update leanPackages.importGraph      --version="$lean4_version"
+
+# mathlib (all deps are nix-packaged, no lakeHash needed).
+nix-update leanPackages.mathlib          --version="$lean4_version"
+
+# Summary.
+changes=()
+if [ "$old_lockstep" != "$lean4_version" ]; then
+  changes+=("lockstep packages: $old_lockstep -> $lean4_version")
+fi
+if [ "$old_pw" != "$pw_version" ]; then
+  changes+=("proofwidgets: $old_pw -> $pw_version")
+fi
+if [ "$old_lsc" != "$lsc_version" ]; then
+  changes+=("LeanSearchClient: $old_lsc -> $lsc_version")
+fi
+
+if [ ${#changes[@]} -eq 0 ]; then
+  echo "leanPackages: already up to date at lean4 $lean4_version"
+else
+  echo "leanPackages: update to lean4 $lean4_version"
+  for c in "${changes[@]}"; do
+    echo "  - $c"
+  done
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f852f8ead5e..a56b0f453660 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2844,6 +2844,8 @@ with pkgs;
 
   leanblueprint = with python3Packages; toPythonApplication leanblueprint;
 
+  leanPackages = callPackage ../top-level/lean-packages.nix { };
+
   inherit (callPackage ../development/tools/lerna { })
     lerna_6
     lerna_8
diff --git a/pkgs/top-level/lean-packages.nix b/pkgs/top-level/lean-packages.nix
new file mode 100644
index 000000000000..64314343a910
--- /dev/null
+++ b/pkgs/top-level/lean-packages.nix
@@ -0,0 +1,45 @@
+# Lean 4 package set.
+#
+# All packages are built against a single Lean toolchain version.
+# Dependencies between packages use `leanDeps` which propagates
+# .olean files via LEAN_PATH (through setup hooks), similar to how
+# Haskell propagates package.conf.d entries.
+#
+# Overriding lean4 propagates to all packages in the set:
+#   leanPackages.overrideScope (self: super: { lean4 = lean4-custom; })
+#
+# Usage:
+#   leanPackages.batteries
+#   leanPackages.mathlib
+#   leanPackages.callPackage ./my-package.nix { }
+{
+  lib,
+  newScope,
+  lean4,
+}:
+
+lib.makeScope newScope (self: {
+  inherit lean4;
+
+  # Resolve via self.callPackage so overriding lean4 in the scope
+  # propagates to the builder (same pattern as coqPackages).
+  buildLakePackage = self.callPackage ../build-support/lake { };
+
+  batteries = self.callPackage ../development/lean-modules/batteries { };
+
+  aesop = self.callPackage ../development/lean-modules/aesop { };
+
+  Qq = self.callPackage ../development/lean-modules/Qq { };
+
+  proofwidgets = self.callPackage ../development/lean-modules/proofwidgets { };
+
+  plausible = self.callPackage ../development/lean-modules/plausible { };
+
+  LeanSearchClient = self.callPackage ../development/lean-modules/LeanSearchClient { };
+
+  Cli = self.callPackage ../development/lean-modules/Cli { };
+
+  importGraph = self.callPackage ../development/lean-modules/importGraph { };
+
+  mathlib = self.callPackage ../development/lean-modules/mathlib { };
+})
