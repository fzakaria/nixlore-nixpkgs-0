From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fluidsynth: add updateScript
Date: Fri, 27 Nov 2026 22:23:20 +0000
Message-ID: <594361.patch.d027570f94a8@nixpkgs.nixlore.dev>
In-Reply-To: <594361@nixpkgs.nixlore.dev>
References: <594361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594361/commits/d027570f94a8efff8fe14e7ac6ea193cc3a89010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 7d36ee3fe8c93a6330ba319dd09ed70b33942e9d)
---
 pkgs/by-name/fl/fluidsynth/package.nix         |  6 ++++++
 .../fl/fluidsynth/update-signalsmith.sh        | 18 ++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100755 pkgs/by-name/fl/fluidsynth/update-signalsmith.sh

diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index 1fa233e6557d..9bd11ac0cbff 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -2,11 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  _experimental-update-script-combinators,
   alsa-lib,
   cmake,
   libjack2,
   libpulseaudio,
   libsndfile,
+  nix-update-script,
   pkg-config,
   testers,
   validatePkgConfig,
@@ -93,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
         versionCheck = true;
       };
     };
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { })
+      ./update-signalsmith.sh
+    ];
   };
 
   meta = {
diff --git a/pkgs/by-name/fl/fluidsynth/update-signalsmith.sh b/pkgs/by-name/fl/fluidsynth/update-signalsmith.sh
new file mode 100755
index 000000000000..0176ac72985c
--- /dev/null
+++ b/pkgs/by-name/fl/fluidsynth/update-signalsmith.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p jq nix
+
+set -euo pipefail
+
+package_file="$(dirname "$0")/package.nix"
+src=$(nix-build -A fluidsynth.src --no-out-link)
+
+awk '$1 == "GIT_REPOSITORY" { n = split($2, p, "/"); repo = p[n]; sub(/\.git$/, "", repo) }
+     $1 == "GIT_TAG" { print repo, $2 }' "$src/signalsmith-audio-basics/CMakeLists.txt" |
+  while read -r repo tag; do
+    if ! grep -q "repo = \"$repo\";" "$package_file"; then
+      echo "error: new signalsmith dependency $repo $tag, add it to $package_file" >&2
+      exit 1
+    fi
+    hash=$(nix store prefetch-file --json --unpack "https://github.com/Signalsmith-Audio/$repo/archive/refs/tags/$tag.tar.gz" | jq -r .hash)
+    sed -i "/repo = \"$repo\";/,/};/ { s|tag = \"[^\"]*\"|tag = \"$tag\"|; s|hash = \"[^\"]*\"|hash = \"$hash\"|; }" "$package_file"
+  done
