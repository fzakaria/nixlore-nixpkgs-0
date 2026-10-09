From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-arm-embedded: 15.3.rel1 -> 15.3.rel2
Date: Fri, 09 Oct 2026 13:50:01 +0000
Message-ID: <572132.patch.ea8c18f254ec@nixpkgs.nixlore.dev>
In-Reply-To: <572132@nixpkgs.nixlore.dev>
References: <572132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572132/commits/ea8c18f254eced87f685e7a33ed84291584c26ab
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gc/gcc-arm-embedded-15/package.nix        | 10 +++--
 pkgs/by-name/gc/gcc-arm-embedded-15/update.sh | 44 +++++++++++++++++++
 2 files changed, 50 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/by-name/gc/gcc-arm-embedded-15/update.sh

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
index 00c93775a945..01fcd8d4b29e 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
@@ -19,16 +19,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcc-arm-embedded";
-  version = "15.3.rel1";
+  version = "15.3.rel2";
 
   src = fetchurl {
     url = "https://gitlab.arm.com/api/v4/projects/tooling%2Fgnu-toolchains-for-arm/packages/generic/gnu-toolchain/${finalAttrs.version}/arm-gnu-toolchain-${finalAttrs.version}-${platform}-arm-none-eabi.tar.xz";
     # hashes obtained from location ${url}.sha256asc
     sha256 =
       {
-        aarch64-darwin = "376808a59ca209c1413236f1c6a509e33da4b29857ab28642b9927cf3048af55";
-        aarch64-linux = "06979e0c8171de58e5dc2a2b2019330a290f30930f27728af98a83e1a7369b3a";
-        x86_64-linux = "563bebb2b97d53382b956d6ee1fe61e2cae26699901417234a37df505ef9b5fa";
+        aarch64-darwin = "b6ccf805aa4fb8c50406256f99cf802385894b86c0cb6c0185dc0e2b5f8288b9";
+        aarch64-linux = "9fc9e6baedf2b6779bd39ce4cc458d3529e200bc92bebe28be18f8942a456ad8";
+        x86_64-linux = "0662b2f01e0cd8b951fd110911d339c35b05998c68a12b3530bbbb4bf6c7874e";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
@@ -62,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Pre-built GNU toolchain from ARM Cortex-M & Cortex-R processors";
     homepage = "https://developer.arm.com/open-source/gnu-toolchain/gnu-rm";
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-15/update.sh b/pkgs/by-name/gc/gcc-arm-embedded-15/update.sh
new file mode 100755
index 000000000000..05faed343af4
--- /dev/null
+++ b/pkgs/by-name/gc/gcc-arm-embedded-15/update.sh
@@ -0,0 +1,44 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl jq coreutils common-updater-scripts
+
+set -euo pipefail
+
+package=gcc-arm-embedded-15
+currentVersion=$(nix-instantiate --eval --strict --json -A "$package.version" | jq -r .)
+version=$(
+  curl --fail --silent --show-error --location \
+    'https://gitlab.arm.com/api/v4/projects/tooling%2Fgnu-toolchains-for-arm/packages?package_type=generic&package_name=gnu-toolchain&order_by=created_at&sort=desc&per_page=100' \
+    | jq -r --arg major "${currentVersion%%.*}" \
+      '.[] | select(.name == "gnu-toolchain") | .version | select(test("^" + $major + "\\.[0-9]+\\.rel[0-9]+$"))' \
+    | sort -V | tail -n 1
+)
+
+if [[ -z "$version" ]]; then
+  echo "Could not find a release for $package" >&2
+  exit 1
+fi
+
+systems=(aarch64-darwin aarch64-linux x86_64-linux)
+hashes=()
+
+# Fetch all checksums before changing the version or any platform's hash.
+for system in "${systems[@]}"; do
+  url=$(nix-instantiate --eval --strict --json --system "$system" \
+    -E "with import ./. {}; ($package.overrideAttrs {
+      version = \"$version\";
+      __intentionallyOverridingVersion = true;
+    }).src.url" | jq -r .)
+  checksum=$(curl --fail --silent --show-error --location "$url.sha256asc")
+  read -r hash _ <<< "$checksum"
+  if [[ ! "$hash" =~ ^[[:xdigit:]]{64}$ ]]; then
+    echo "Invalid SHA-256 checksum for $system" >&2
+    exit 1
+  fi
+  hashes+=("$hash")
+done
+
+# Also refresh hashes when the version already matches, to repair partial updates.
+for i in "${!systems[@]}"; do
+  update-source-version "$package" "$version" "${hashes[$i]}" \
+    --system="${systems[$i]}" --ignore-same-version
+done
