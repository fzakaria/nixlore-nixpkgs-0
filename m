From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tabnine: drop
Date: Sat, 03 Oct 2026 11:44:06 +0000
Message-ID: <569768.patch.6a90ff0f14e5@nixpkgs.nixlore.dev>
In-Reply-To: <569768@nixpkgs.nixlore.dev>
References: <569768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569768/commits/6a90ff0f14e561af5c86b8259a5880f772fe0cf6
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabnine/package.nix  | 53 ----------------------------
 pkgs/by-name/ta/tabnine/sources.json | 13 -------
 pkgs/by-name/ta/tabnine/update.sh    | 49 -------------------------
 pkgs/top-level/aliases.nix           |  1 +
 4 files changed, 1 insertion(+), 115 deletions(-)
 delete mode 100644 pkgs/by-name/ta/tabnine/package.nix
 delete mode 100644 pkgs/by-name/ta/tabnine/sources.json
 delete mode 100755 pkgs/by-name/ta/tabnine/update.sh

diff --git a/pkgs/by-name/ta/tabnine/package.nix b/pkgs/by-name/ta/tabnine/package.nix
deleted file mode 100644
index 0d95b9d19724..000000000000
--- a/pkgs/by-name/ta/tabnine/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  unzip,
-}:
-let
-  sources = lib.importJSON ./sources.json;
-  platform =
-    if (builtins.hasAttr stdenv.hostPlatform.system sources.platforms) then
-      builtins.getAttr (stdenv.hostPlatform.system) sources.platforms
-    else
-      throw "Not supported on ${stdenv.hostPlatform.system}";
-in
-stdenv.mkDerivation {
-  pname = "tabnine";
-  inherit (sources) version;
-
-  src = fetchurl {
-    url = "https://update.tabnine.com/bundles/${sources.version}/${platform.name}/TabNine.zip";
-    inherit (platform) hash;
-  };
-
-  dontBuild = true;
-
-  # Work around the "unpacker appears to have produced no directories"
-  # case that happens when the archive doesn't have a subdirectory.
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 TabNine $out/bin/TabNine
-    install -Dm755 TabNine-deep-cloud $out/bin/TabNine-deep-cloud
-    install -Dm755 TabNine-deep-local $out/bin/TabNine-deep-local
-    install -Dm755 WD-TabNine $out/bin/WD-TabNine
-    runHook postInstall
-  '';
-
-  passthru = {
-    platform = platform.name;
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    homepage = "https://tabnine.com";
-    description = "Smart Compose for code that uses deep learning to help you write code faster";
-    license = lib.licenses.unfree;
-    platforms = lib.attrNames sources.platforms;
-    maintainers = with lib.maintainers; [ lovesegfault ];
-  };
-}
diff --git a/pkgs/by-name/ta/tabnine/sources.json b/pkgs/by-name/ta/tabnine/sources.json
deleted file mode 100644
index 47c98df25987..000000000000
--- a/pkgs/by-name/ta/tabnine/sources.json
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  "version": "4.154.0",
-  "platforms": {
-    "x86_64-linux": {
-      "name": "x86_64-unknown-linux-musl",
-      "hash": "sha256-FGhe3ih8WEOW/jfT7t+9IK7f17b4JwCXuQfwxZyOUNU="
-    },
-    "aarch64-darwin": {
-      "name": "aarch64-apple-darwin",
-      "hash": "sha256-8bwrbMQJkBMLgWt0n6R6uc+s6SxZr8JiGM+2ni5lgqY="
-    }
-  }
-}
diff --git a/pkgs/by-name/ta/tabnine/update.sh b/pkgs/by-name/ta/tabnine/update.sh
deleted file mode 100755
index 928899327139..000000000000
--- a/pkgs/by-name/ta/tabnine/update.sh
+++ /dev/null
@@ -1,49 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq git
-#shellcheck shell=bash
-
-set -euo pipefail
-
-SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
-
-function prefetch-sri() {
-    nix-prefetch-url "$1" 2>/dev/null |
-        xargs nix --experimental-features nix-command hash to-sri --type sha256
-}
-
-declare -A platforms=(
-    [x86_64-unknown-linux-musl]="x86_64-linux"
-    [aarch64-apple-darwin]="aarch64-darwin"
-)
-
-old_version="$(jq -r '.version' "$SCRIPT_DIR/sources.json")"
-new_version="$(curl -sS https://update.tabnine.com/bundles/version)"
-
-echo "Updating $old_version -> $new_version"
-
-sources_tmp="$(mktemp)"
-trap 'rm -f "$sources_tmp"' EXIT
-
-cat <<EOF >"$sources_tmp"
-{
-  "version": "$new_version",
-  "platforms": {}
-}
-EOF
-
-for platform in "${!platforms[@]}"; do
-    url="https://update.tabnine.com/bundles/${new_version}/${platform}/TabNine.zip"
-    hash="$(prefetch-sri "$url")"
-    nix_platform="${platforms[$platform]}"
-    cat <<<"$(jq --arg nix_platform "$nix_platform" --arg platform "$platform" --arg hash "$hash" '.platforms += {($nix_platform): {name: $platform, hash: $hash}}' "$sources_tmp")" >"$sources_tmp"
-done
-
-cp "$sources_tmp" "$SCRIPT_DIR/sources.json"
-
-if [[ `git status --porcelain "$SCRIPT_DIR/sources.json"` ]]; then
-    git add "$SCRIPT_DIR/sources.json"
-    git commit -m "tabnine: $old_version -> $new_version"
-else
-    echo "No changes made to $SCRIPT_DIR/sources.json, skipping commit"
-fi
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97024b898b30..792c866b945a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2524,6 +2524,7 @@ mapAliases {
   synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
+  tabnine = throw "'tabnine' has been removed as its source is unavailable"; # Added 2026-10-03
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
   taplo-cli = throw "'taplo-cli' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
   taplo-lsp = throw "'taplo-lsp' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
