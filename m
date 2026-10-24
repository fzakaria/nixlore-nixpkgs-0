From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: add aarch64-linux support
Date: Sat, 24 Oct 2026 11:49:58 +0000
Message-ID: <578297.patch.f2b7a6fff986@nixpkgs.nixlore.dev>
In-Reply-To: <578297@nixpkgs.nixlore.dev>
References: <578297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578297/commits/f2b7a6fff9865afd1b65de6693db814c4678079c
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 12 +++++++++---
 pkgs/by-name/gi/gitkraken/update.sh   | 17 +++++++++--------
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 6211662f2d29..a82c11283b99 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -66,6 +66,11 @@ let
       hash = "sha256-cwywSlQuDrD6XT6hGESk3PHvu1iiFXtNH5byKeSz3Ds=";
     };
 
+    aarch64-linux = fetchzip {
+      url = "https://api.gitkraken.dev/releases/production/linux/arm64/${version}/gitkraken-aarch64.tar.gz";
+      hash = "sha256-RQaksfx2umaso50Q59pap5gmY6C2qODEGoU8QeVipL0=";
+    };
+
     aarch64-darwin = fetchzip {
       url = "https://api.gitkraken.dev/releases/production/darwin/arm64/${version}/GitKraken-v${version}.zip";
       hash = "sha256-85/4Tp2VVfxoq9QjW8uXLuOIkAA9MtWh0IRcy/IcKdg=";
@@ -202,9 +207,10 @@ let
 
       # SSL and permissions fix for bundled nodegit
       pushd $out/share/${pname}/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release
-      mv nodegit-x64-ubuntu-20.node nodegit-x64-ubuntu-20-ssl-1.1.1.node
-      mv nodegit-x64-ubuntu-20-ssl-static.node nodegit-x64-ubuntu-20.node
-      chmod 755 nodegit-x64-ubuntu-20.node
+      arch="${if stdenv.hostPlatform.isAarch64 then "arm64" else "x64"}"
+      mv nodegit-$arch-ubuntu-20.node nodegit-$arch-ubuntu-20-ssl-1.1.1.node
+      mv nodegit-$arch-ubuntu-20-ssl-static.node nodegit-$arch-ubuntu-20.node
+      chmod 755 nodegit-$arch-ubuntu-20.node
       popd
 
       # Devendor bundled git
diff --git a/pkgs/by-name/gi/gitkraken/update.sh b/pkgs/by-name/gi/gitkraken/update.sh
index 3330868113c0..48ef49998de8 100755
--- a/pkgs/by-name/gi/gitkraken/update.sh
+++ b/pkgs/by-name/gi/gitkraken/update.sh
@@ -6,25 +6,26 @@ set -euo pipefail
 scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
 nixpkgs=$(realpath "$scriptDir"/../../../..)
 
-# All architectures are released together, therefore we get the latest version from the linux release
-# NOTE: for some reason, the darwin RELEASES (ie. /darwin/RELEASES) file returns a frozen version...
-echo >&2 "=== Obtaining version data from release.axocdn.com..."
+# All architectures are released together, therefore we get the latest version from the Linux x86_64 release
+echo >&2 "=== Obtaining latest version..."
 version=$(curl -fsSL https://api.gitkraken.dev/releases/production/linux/x64/RELEASES | jq -r '.name')
+echo >&2 "Latest version: $version"
 
 # Hardcoded URLs to compute hashes
 declare -A tarballs=(
   ["x86_64-linux"]="https://api.gitkraken.dev/releases/production/linux/x64/${version}/gitkraken-amd64.tar.gz"
+  ["aarch64-linux"]="https://api.gitkraken.dev/releases/production/linux/arm64/${version}/gitkraken-aarch64.tar.gz"
   ["aarch64-darwin"]="https://api.gitkraken.dev/releases/production/darwin/arm64/${version}/GitKraken-v${version}.zip"
 )
 
-for arch in "${!tarballs[@]}"; do
+for system in "${!tarballs[@]}"; do
   # We precalculate the hash before calling update-source-version because it attempts to calculate each architecture's
   # package's hash by running `nix-build --system <architecture> -A gitkraken.src` which causes cross compiling headaches
-  echo >&2 "=== Downloading ${arch} package and computing its hash..."
-  hash=$(nix-hash --sri --type sha256 "$(nix-prefetch-url --print-path --unpack "${tarballs[${arch}]}" | tail -n1)")
-  echo >&2 "=== Updating package.nix for ${arch}..."
+  echo >&2 "=== Downloading ${system} package and computing its hash..."
+  hash=$(nix-hash --sri --type sha256 "$(nix-prefetch-url --print-path --unpack "${tarballs[${system}]}" | tail -n1)")
+  echo >&2 "=== Updating package.nix for ${system}..."
   # update-source-version expects to be at the root of nixpkgs
-  (cd "${nixpkgs}" && update-source-version gitkraken "${version}" "${hash}" --system="${arch}" --ignore-same-version)
+  (cd "${nixpkgs}" && update-source-version gitkraken "${version}" "${hash}" --system="${system}" --ignore-same-version)
 done
 
 echo >&2 "=== Done!"
