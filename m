From: "Yann Hodiesne" <yann@hodiesne.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: add aarch64 support
Date: Mon, 19 Oct 2026 21:02:10 +0000
Message-ID: <576121.patch.55f122a37c93@nixpkgs.nixlore.dev>
In-Reply-To: <576121@nixpkgs.nixlore.dev>
References: <576121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576121/commits/55f122a37c9394d58c6ff3f0311ceae7cd4141bf
X-GitHub-Login: yannhodiesne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch the arm64 .deb from the cider repo on aarch64 hosts instead of the x64 build
---
 pkgs/by-name/ci/cider-2/package.nix | 21 +++++++++++++++-----
 pkgs/by-name/ci/cider-2/updater.sh  | 30 ++++++++++++++++-------------
 2 files changed, 33 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index fe6de60c3096..12fffb049c47 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -20,10 +20,18 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "cider-2";
   version = "4.0.17";
 
-  src = fetchurl {
-    url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-x64.deb";
-    hash = "sha256-CanpS0yydWOkGKp/8SIVSJ7EavFUs9xBxUgmL9AUXJU=";
-  };
+  src = fetchurl (
+    if stdenv.hostPlatform.isAarch64 then
+      {
+        url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-arm64.deb";
+        hash = "sha256-HA68YE3z08yFg+1OETondI44ysT/PKjRmntObS+nTe4=";
+      }
+    else
+      {
+        url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-x64.deb";
+        hash = "sha256-CanpS0yydWOkGKp/8SIVSJ7EavFUs9xBxUgmL9AUXJU=";
+      }
+  );
 
   nativeBuildInputs = [
     dpkg
@@ -99,6 +107,9 @@ stdenv.mkDerivation (finalAttrs: {
       antoineco
       l0r3v
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 })
diff --git a/pkgs/by-name/ci/cider-2/updater.sh b/pkgs/by-name/ci/cider-2/updater.sh
index ddc0cd6afbed..c24229477e3d 100755
--- a/pkgs/by-name/ci/cider-2/updater.sh
+++ b/pkgs/by-name/ci/cider-2/updater.sh
@@ -4,32 +4,36 @@
 set -euo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
-LATEST_DEB=$(curl -s https://repo.cider.sh/apt/pool/main/ | \
-    grep -oP 'cider-v(\d+\.\d+\.\d+(?:\.\d+)?)-linux-x64\.deb' | \
-    sort -rV | head -n 1)
+NEW_VERSION=$(curl -s https://repo.cider.sh/apt/pool/main/ |
+  grep -oP 'cider-v(\d+\.\d+\.\d+(?:\.\d+)?)-linux-x64\.deb' |
+  sed -E 's|cider-v([0-9.]+)-linux-x64\.deb|\1|' |
+  sort -rV | head -n 1)
 
-if [[ -z "$LATEST_DEB" ]]; then
+if [[ -z "$NEW_VERSION" ]]; then
   echo "Could not find latest Cider .deb!" >&2
   exit 1
 fi
 
-NEW_VERSION=$(echo "$LATEST_DEB" | sed -E 's|cider-v([0-9.]+)-linux-x64\.deb|\1|')
-DEB_URL="https://repo.cider.sh/apt/pool/main/${LATEST_DEB}"
+X64_DEB_URL="https://repo.cider.sh/apt/pool/main/cider-v${NEW_VERSION}-linux-x64.deb"
+ARM64_DEB_URL="https://repo.cider.sh/apt/pool/main/cider-v${NEW_VERSION}-linux-arm64.deb"
 
 OLD_VERSION="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
 
 echo "comparing versions $OLD_VERSION -> $NEW_VERSION"
 if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
-    echo "Already up to date!"
-    if [[ "${1-default}" != "--deps-only" ]]; then
-      exit 0
-    fi
+  echo "Already up to date!"
+  if [[ "${1-default}" != "--deps-only" ]]; then
+    exit 0
+  fi
 fi
 
 cd ../../../..
 
 if [[ "${1-default}" != "--deps-only" ]]; then
-    SHA="$(nix-prefetch-url --quiet --type sha256 $DEB_URL)"
-    SRI=$(nix --experimental-features nix-command hash to-sri "sha256:$SHA")
-    update-source-version cider-2 "$NEW_VERSION" "$SRI"
+  X64_SHA="$(nix-prefetch-url --quiet --type sha256 $X64_DEB_URL)"
+  ARM64_SHA="$(nix-prefetch-url --quiet --type sha256 $ARM64_DEB_URL)"
+  X64_SRI=$(nix --experimental-features nix-command hash convert --hash-algo sha256 --to sri "$X64_SHA")
+  ARM64_SRI=$(nix --experimental-features nix-command hash convert --hash-algo sha256 --to sri "$ARM64_SHA")
+  update-source-version cider-2 "$NEW_VERSION" "$X64_SRI"  --system=x86_64-linux
+  update-source-version cider-2 "$NEW_VERSION" "$ARM64_SRI" --system=aarch64-linux --ignore-same-version
 fi
