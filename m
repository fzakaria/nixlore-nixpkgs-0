From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] swipeaerospace: add update script
Date: Fri, 09 Oct 2026 13:00:03 +0000
Message-ID: <572115.patch.8abe55e9a828@nixpkgs.nixlore.dev>
In-Reply-To: <572115@nixpkgs.nixlore.dev>
References: <572115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572115/commits/8abe55e9a8285e2ae74c0732a8da6e4d4cef0ec5
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swipeaerospace/package.nix |  2 +
 pkgs/by-name/sw/swipeaerospace/update.sh   | 58 ++++++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100755 pkgs/by-name/sw/swipeaerospace/update.sh

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index 30cac4810c7a..ea7158a21aaa 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -99,6 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
       "$out/Applications/SwipeAeroSpace.app"
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Switch AeroSpace workspaces by swiping";
     homepage = "https://github.com/MediosZ/SwipeAeroSpace";
diff --git a/pkgs/by-name/sw/swipeaerospace/update.sh b/pkgs/by-name/sw/swipeaerospace/update.sh
new file mode 100755
index 000000000000..8653cc38a0bd
--- /dev/null
+++ b/pkgs/by-name/sw/swipeaerospace/update.sh
@@ -0,0 +1,58 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. --pure -i bash -p bash cacert coreutils git gnused nix nix-update swift swiftpm
+# shellcheck shell=bash
+set -euo pipefail
+
+if [[ $# -gt 1 ]]; then
+  echo "Expected at most one version argument." >&2
+  exit 2
+fi
+if [[ ${1:-} == --help || ${1:-} == -h ]]; then
+  echo "Usage: $0 [version] (default: latest stable release; run from the nixpkgs root)"
+  exit 0
+fi
+
+packageDir="$PWD/pkgs/by-name/sw/swipeaerospace"
+packageFile="$packageDir/package.nix"
+for file in package.nix Package.swift Package.resolved; do
+  test -f "$packageDir/$file"
+done
+# Failed updates leave partial changes for review with git diff.
+workDir=$(mktemp -d)
+trap 'rm -rf "$workDir"' EXIT
+
+# Update the source first; the dependency hash needs the new lock file.
+nix-update swipeaerospace --src-only --version "${1:-stable}"
+sourcePath=$(nix-build --no-out-link -A swipeaerospace.src)
+# SwiftPM needs a writable source tree outside the Nix store.
+cp -R "$sourcePath" "$workDir/source"
+chmod -R u+w "$workDir/source"
+
+# Use upstream's lock file as the starting point, with our application manifest.
+cp "$packageDir/Package.swift" "$workDir/source/Package.swift"
+# Use the compiler provided by this Nix shell.
+export SWIFT_EXEC
+SWIFT_EXEC=$(command -v swiftc)
+swift package --package-path "$workDir/source" resolve
+cp "$workDir/source/Package.resolved" "$packageDir/Package.resolved"
+
+# Debug and Release must agree on the bundle build number.
+buildNumber=$(sed -n 's/^[[:space:]]*CURRENT_PROJECT_VERSION = \(.*\);/\1/p' \
+  "$sourcePath/SwipeAeroSpace.xcodeproj/project.pbxproj" | sort -u)
+if [[ ! $buildNumber =~ ^[0-9]+$ ]]; then
+  echo "Could not determine a unique bundle build number; check the Xcode project." >&2
+  exit 1
+fi
+# Refuse a silent no-op or an ambiguous replacement after expression changes.
+bundleVersion=$(sed -n 's/^[[:space:]]*CFBundleVersion = \(.*\);$/\1/p' "$packageFile")
+if [[ ! $bundleVersion =~ ^\"[0-9]+\"$ ]]; then
+  echo "Expected exactly one numeric CFBundleVersion in $packageFile." >&2
+  exit 1
+fi
+sed -i "s/CFBundleVersion = \"[0-9]*\";/CFBundleVersion = \"$buildNumber\";/" "$packageFile"
+
+# vendorStaging is the fixed-output dependency fetcher behind fetchSwiftPMDeps.
+nix-update swipeaerospace.swiftpmDeps.vendorStaging --version skip --no-src \
+  --override-filename "$packageFile"
+
+echo "Updated. Review upstream build settings, then build and run nixpkgs-review."
