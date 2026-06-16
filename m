From: "Qubasa" <consulting@qube.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sunshine: fix updater script
Date: Tue, 16 Jun 2026 21:14:53 +0000
Message-ID: <532472.patch.4c14f3f2aba3@nixpkgs.nixlore.dev>
In-Reply-To: <532472@nixpkgs.nixlore.dev>
References: <532472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532472/commits/4c14f3f2aba39329d060a074fa1034d6f72360e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script broke when invoked from the package directory: nix-update
looked for a default.nix in the cwd. Move to the nixpkgs root before
calling it.

`--generate-lockfile` and the npmDepsHash refresh are mutually exclusive
in a single nix-update pass, so the ui subpackage hash was never
updated.
Split the ui update into two passes.

Also restore the early-exit when UPDATE_NIX_OLD_VERSION matches, quote
$version, and add the shellcheck shell directive.

Assisted-by: Claude Code 4.7
(cherry picked from commit 0085f4f7a8c03cac61915396708feb96f8895c7b)
---
 pkgs/by-name/su/sunshine/updater.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/updater.sh b/pkgs/by-name/su/sunshine/updater.sh
index 82e74a44c0e3..6092a8bfd582 100755
--- a/pkgs/by-name/su/sunshine/updater.sh
+++ b/pkgs/by-name/su/sunshine/updater.sh
@@ -1,13 +1,20 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p gnugrep curl jq nix-update
+# shellcheck shell=bash
 
 set -euo pipefail
 
+cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."
+
 version=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --location https://api.github.com/repos/LizardByte/Sunshine/releases/latest | jq --raw-output .tag_name | grep -oP "^v\K.*")
 
-if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
+if [[ "${UPDATE_NIX_OLD_VERSION:-}" == "$version" ]]; then
     echo "Already up to date!"
     exit 0
 fi
 
-nix-update sunshine --version $version --generate-lockfile --subpackage ui
+nix-update sunshine --version "$version"
+# `--generate-lockfile` only regenerates package-lock.json; it skips the npmDepsHash
+# refresh (see nix-update's dependency_hashes.py). Run a second pass to update the hash.
+nix-update sunshine --version=skip --generate-lockfile --subpackage ui
+nix-update sunshine --version=skip --subpackage ui
