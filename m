From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akeyless: init at 1.143.0
Date: Fri, 08 May 2026 15:18:15 +0000
Message-ID: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
In-Reply-To: <518105@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105/commits/3679c4038a97e3ae4534e7da1111279457e6c291
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added __structuredAttrs and strictDeps

Fixed x86_64-darwin hash
---
 pkgs/by-name/ak/akeyless/package.nix | 68 ++++++++++++++++++++++++++
 pkgs/by-name/ak/akeyless/update.sh   | 73 ++++++++++++++++++++++++++++
 2 files changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/ak/akeyless/package.nix
 create mode 100755 pkgs/by-name/ak/akeyless/update.sh

diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
new file mode 100644
index 000000000000..7e637dc3dab5
--- /dev/null
+++ b/pkgs/by-name/ak/akeyless/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  installShellFiles,
+}:
+
+let
+  version = "1.143.0";
+
+  completionSrc = fetchurl {
+    url = "https://download.akeyless.io/Akeyless_Artifacts/Linux/CLI/akeyless.bash_completion";
+    hash = "sha256-ZNS8FWcBwu7QFtH7joJiAWctuA8Ny7SGXRmlBbrxaQo=";
+  };
+
+  srcs = {
+    x86_64-darwin = {
+      url = "https://download.akeyless.io/Akeyless_Artifacts/MacOS/CLI/akeyless";
+      hash = "sha256-O4rFqbTnVbCRvk7V6CN0CHd78pZoFekhjb5Abkyltco=";
+    };
+    aarch64-darwin = {
+      url = "https://download.akeyless.io/Akeyless_Artifacts/MacOS/CLI/akeyless-arm";
+      hash = "sha256-OaAO9y2G+5Q4y3Cjpm4aYyD/M6OAU8fpReVh5IJpzsw=";
+    };
+    x86_64-linux = {
+      url = "https://download.akeyless.io/Akeyless_Artifacts/Linux/CLI/akeyless";
+      hash = "sha256-4KsH8YWPGhot3XyvVJFStRj5A8FYhpDEsnpgqU6JhIY=";
+    };
+  };
+in
+stdenv.mkDerivation {
+  pname = "akeyless";
+  inherit version;
+
+  src = fetchurl (
+    srcs.${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}")
+  );
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 $src $out/bin/akeyless
+    installShellCompletion --bash --name akeyless ${completionSrc}
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Akeyless CLI";
+    homepage = "https://www.akeyless.io";
+    license = lib.licenses.unfree;
+    mainProgram = "akeyless";
+    maintainers = with lib.maintainers; [ frantathefranta ];
+    platforms = lib.attrNames srcs;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/ak/akeyless/update.sh b/pkgs/by-name/ak/akeyless/update.sh
new file mode 100755
index 000000000000..7440e7b41e76
--- /dev/null
+++ b/pkgs/by-name/ak/akeyless/update.sh
@@ -0,0 +1,73 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused jq
+
+set -euo pipefail
+
+DIRNAME=$(dirname "$0")
+readonly DIRNAME
+readonly FORMULA_URL="https://raw.githubusercontent.com/akeylesslabs/homebrew-tap/main/Formula/akeyless.rb"
+readonly NIX_FLAGS=(--extra-experimental-features 'nix-command')
+
+# Fetch the Homebrew formula for the latest version number.
+# The formula is used solely for version detection — it reliably tracks releases
+# and is more up-to-date than the official changelog at
+# https://download.akeyless.io/Akeyless_Changelog/cli.yaml, which lags by at
+# least one release. Hashes are fetched directly from upstream (see below).
+formula=$(curl --silent --fail "$FORMULA_URL")
+
+# Parse version
+new_version=$(printf '%s\n' "$formula" | grep -oE 'version "[0-9.]+"' | grep -oE '[0-9.]+')
+echo "Latest version: $new_version"
+
+current_version=$(grep -oE 'version = "[0-9.]+"' "$DIRNAME/package.nix" | grep -oE '[0-9.]+')
+echo "Current version: $current_version"
+
+if [[ "$current_version" == "$new_version" ]]; then
+  echo "akeyless is up-to-date"
+  exit 0
+fi
+
+# Fetch hashes by downloading the actual binaries.
+# We do this for all platforms (not just Linux) because converting the hex hashes
+# from the Homebrew formula via `nix hash convert` can produce a subtly wrong value —
+# Nix and Homebrew may hash the same file differently, and the URL may have been
+# re-served since the formula was pinned.
+new_darwin_x86=$(nix "${NIX_FLAGS[@]}" store prefetch-file --json \
+  "https://download.akeyless.io/Akeyless_Artifacts/MacOS/CLI/akeyless" | jq -r .hash)
+new_darwin_arm=$(nix "${NIX_FLAGS[@]}" store prefetch-file --json \
+  "https://download.akeyless.io/Akeyless_Artifacts/MacOS/CLI/akeyless-arm" | jq -r .hash)
+new_linux=$(nix "${NIX_FLAGS[@]}" store prefetch-file --json \
+  "https://download.akeyless.io/Akeyless_Artifacts/Linux/CLI/akeyless" | jq -r .hash)
+new_completion=$(nix "${NIX_FLAGS[@]}" store prefetch-file --json \
+  "https://download.akeyless.io/Akeyless_Artifacts/Linux/CLI/akeyless.bash_completion" | jq -r .hash)
+
+echo "x86_64-darwin hash: $new_darwin_x86"
+echo "aarch64-darwin hash: $new_darwin_arm"
+echo "x86_64-linux  hash: $new_linux"
+echo "bash_completion hash: $new_completion"
+
+# Helper: read the hash that follows a given URL string in package.nix.
+# Uses the trailing `";` to avoid partial matches (e.g. akeyless vs akeyless-arm).
+get_current_hash() {
+  local url_suffix="$1"
+  awk -v needle="$url_suffix" \
+    'index($0, needle) > 0 { found=1; next }
+     found && /hash =/ { match($0, /sha256-[^"]+/); print substr($0, RSTART, RLENGTH); exit }' \
+    "$DIRNAME/package.nix"
+}
+
+current_darwin_x86=$(get_current_hash 'MacOS/CLI/akeyless";')
+current_darwin_arm=$(get_current_hash 'MacOS/CLI/akeyless-arm";')
+current_linux=$(get_current_hash 'Linux/CLI/akeyless";')
+current_completion=$(get_current_hash 'Linux/CLI/akeyless.bash_completion";')
+
+# Update version string
+sed -i "s|version = \"$current_version\";|version = \"$new_version\";|" "$DIRNAME/package.nix"
+
+# Replace hashes (only when the current hash is non-empty)
+[[ -n "$current_darwin_x86" ]] && sed -i "s|$current_darwin_x86|$new_darwin_x86|"   "$DIRNAME/package.nix"
+[[ -n "$current_darwin_arm" ]] && sed -i "s|$current_darwin_arm|$new_darwin_arm|"   "$DIRNAME/package.nix"
+[[ -n "$current_linux"      ]] && sed -i "s|$current_linux|$new_linux|"             "$DIRNAME/package.nix"
+[[ -n "$current_completion" ]] && sed -i "s|$current_completion|$new_completion|"   "$DIRNAME/package.nix"
+
+echo "Done. Updated $DIRNAME/package.nix to $new_version"
