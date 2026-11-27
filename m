From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-cli: move sources to sources.json, add musl platforms
Date: Fri, 27 Nov 2026 20:04:50 +0000
Message-ID: <594330.patch.edae56c7ff1f@nixpkgs.nixlore.dev>
In-Reply-To: <594330@nixpkgs.nixlore.dev>
References: <594330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594330/commits/edae56c7ff1ff1cd56e574ee44d5a3f4a8c6541a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/an/antigravity-cli/package.nix  | 34 ++++-----------
 pkgs/by-name/an/antigravity-cli/sources.json | 31 ++++++++++++++
 pkgs/by-name/an/antigravity-cli/update.sh    | 45 +++++++++++---------
 3 files changed, 66 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/an/antigravity-cli/sources.json

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index 240e98f3049c..423fdadcb10f 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -5,36 +5,20 @@
   autoPatchelfHook,
   versionCheckHook,
 }:
-let
-  version = "1.5.21";
-  buildId = "5042421164277760";
-  wholeVersion = "${version}-${buildId}";
 
-  throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
-
-  sourceData = {
-    x86_64-linux = fetchurl {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/linux-x64/cli_linux_x64.tar.gz";
-      hash = "sha256-vYNU7acOxEdAa93pu8NhiKdnbAYn/kzZnCZvQ80gf9I=";
-    };
-    aarch64-linux = fetchurl {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/linux-arm/cli_linux_arm64.tar.gz";
-      hash = "sha256-3rHXZloG4N+sEFfqriu2qlX/4bqxvtqG/8k5WKoszCQ=";
-    };
-    aarch64-darwin = fetchurl {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/darwin-arm/cli_mac_arm64.tar.gz";
-      hash = "sha256-MBQ+0Ru/Q9wKMK92JFaVqj+FCQw4vYd3UL36WCeq56g=";
-    };
-  };
-in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "antigravity-cli";
-  inherit version;
+  inherit (finalAttrs.passthru.sources) version;
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  src = sourceData.${stdenvNoCC.hostPlatform.system} or throwSystem;
+  src =
+    with stdenvNoCC.hostPlatform;
+    fetchurl (
+      finalAttrs.passthru.sources.platforms.${system}.${libc}
+        or (throw "Unsupported platform: ${system} with ${libc}")
+    );
 
   sourceRoot = ".";
 
@@ -55,7 +39,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    inherit wholeVersion; # for the updateScript
+    sources = lib.importJSON ./sources.json;
     updateScript = ./update.sh;
   };
 
@@ -69,7 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       kirillrdy
       u3kkasha
     ];
-    platforms = lib.attrNames sourceData;
+    platforms = lib.attrNames finalAttrs.passthru.sources.platforms;
     mainProgram = "agy";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/an/antigravity-cli/sources.json b/pkgs/by-name/an/antigravity-cli/sources.json
new file mode 100644
index 000000000000..31af825e3c2e
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-cli/sources.json
@@ -0,0 +1,31 @@
+{
+  "platforms": {
+    "aarch64-darwin": {
+      "libSystem": {
+        "hash": "sha512-8XPkG35vWXs4JcQUAft6GcPEe/s1HpxRJvLuaQnIPMuFo4Ymm4O9/WDBmm7Xnqjb+DKyhriDTaYmLCQGJ1No5w==",
+        "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-5949881047711744/darwin-arm/cli_mac_arm64.tar.gz"
+      }
+    },
+    "aarch64-linux": {
+      "glibc": {
+        "hash": "sha512-H2844tSBYYAHbpKhlDvsgC3QYDEdZlxHcB/MnOESvaooKqgvO1sH/KVvzjW8Br47Wy/C2rwXurOKyqA1gdsMhg==",
+        "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-5949881047711744/linux-arm/cli_linux_arm64.tar.gz"
+      },
+      "musl": {
+        "hash": "sha512-kp0OY4Iwco86MhN85Mjp3e8wgLcMM1cVfA3wvwVMLyEq+eZL4BGVnhv6qkALyA5JSjmFZ6mj/BNEWHWEwiszHw==",
+        "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-5949881047711744/linux-arm-musl/cli_linux_arm64_musl.tar.gz"
+      }
+    },
+    "x86_64-linux": {
+      "glibc": {
+        "hash": "sha512-+z9OTFXK9pj6htV8GOzyANDc/mdxh0AeF1VJD/WvUi+GTygbZqckeohRvo8MnX/2p+GUJ0exbfXlCFbfB4p4RA==",
+        "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-5949881047711744/linux-x64/cli_linux_x64.tar.gz"
+      },
+      "musl": {
+        "hash": "sha512-bXRSl3pUNMXPfLwm9rLRv6IMFEKQVizUs6z3IbnXzbugSmtufdvCyKudSx+LLrivGk5y3+5loWAxLvPFwFYVhg==",
+        "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-5949881047711744/linux-x64-musl/cli_linux_x64_musl.tar.gz"
+      }
+    }
+  },
+  "version": "1.5.21"
+}
diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
index 61ca43ac4483..3ec3d89eabad 100755
--- a/pkgs/by-name/an/antigravity-cli/update.sh
+++ b/pkgs/by-name/an/antigravity-cli/update.sh
@@ -1,32 +1,39 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq
+#!nix-shell -i bash -p bash curl jq nix
 
 set -euo pipefail
 
-packageFile=pkgs/by-name/an/antigravity-cli/package.nix
+sourcesFile=pkgs/by-name/an/antigravity-cli/sources.json
 baseUrl=https://storage.googleapis.com/antigravity-public/antigravity-cli
 
-currentVersion=$(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-cli.version or (lib.getVersion antigravity-cli)")
-latestVersion=$(curl $baseUrl/latest)
+currentVersion=$(jq -r .version "$sourcesFile")
+latestVersion=$(curl -sSfL "$baseUrl/latest")
 
 if [[ "$currentVersion" == "$latestVersion" ]]; then
     echo "package is up-to-date: $currentVersion"
     exit 0
 fi
 
-# urls unfortunately include a weird buildid that make it hard to get
-latestWholeVersion=$(curl $baseUrl/$latestVersion/manifest.json | jq -r '.platforms."linux-x64".url' | cut -d/ -f6)
-latestBuildId=${latestWholeVersion#*-}
-currentBuildId=$(sed -n 's/.*buildId = "\([^"]*\)";.*/\1/p' "$packageFile")
-
-sed -i "s/buildId = \"$currentBuildId\";/buildId = \"$latestBuildId\";/" "$packageFile"
-update-source-version --version-key=version antigravity-cli $latestVersion || true
-
-for system in \
-    x86_64-linux \
-    aarch64-linux \
-    aarch64-darwin; do
-    hash=$(nix store prefetch-file --json --hash-type sha256 \
-      $(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-cli.src.url" --system "$system") | jq -r '.hash')
-    update-source-version --version-key=version antigravity-cli $latestVersion $hash --system=$system --ignore-same-version
+manifest=$(curl -sSfL "$baseUrl/$latestVersion/manifest.json")
+
+declare -A platforms=(
+    [x86_64-linux.glibc]=linux-x64
+    [x86_64-linux.musl]=linux-x64-musl
+    [aarch64-linux.glibc]=linux-arm
+    [aarch64-linux.musl]=linux-arm-musl
+    [aarch64-darwin.libSystem]=darwin-arm
+)
+
+sources=$(jq -n --arg version "$latestVersion" '{version: $version, platforms: {}}')
+
+for platform in "${!platforms[@]}"; do
+    entry=$(jq -e --arg p "${platforms[$platform]}" '.platforms[$p]' <<<"$manifest")
+    url=$(jq -r .url <<<"$entry")
+    hash=$(nix --extra-experimental-features nix-command hash convert \
+        --hash-algo sha512 --to sri "$(jq -r .sha512 <<<"$entry")")
+    sources=$(jq --arg system "${platform%.*}" --arg libc "${platform#*.}" \
+        --arg url "$url" --arg hash "$hash" \
+        '.platforms[$system][$libc] = {url: $url, hash: $hash}' <<<"$sources")
 done
+
+jq -S . <<<"$sources" >"$sourcesFile"
