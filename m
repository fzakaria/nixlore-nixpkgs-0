From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] trezor-suite: 26.10.3 -> 26.11.2
Date: Mon, 30 Nov 2026 14:25:12 +0000
Message-ID: <595583.patch.008a9b1662e9@nixpkgs.nixlore.dev>
In-Reply-To: <595583@nixpkgs.nixlore.dev>
References: <595583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595583/commits/008a9b1662e99c24809f885a77654cedde5a51d0
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb2aa992b4e05a0958b826afa4b0c1104ae436c4)
---
 pkgs/by-name/tr/trezor-suite/package.nix | 10 +++++-----
 pkgs/by-name/tr/trezor-suite/update.sh   |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/trezor-suite/package.nix b/pkgs/by-name/tr/trezor-suite/package.nix
index 1e7c2fde3dbe..1ead1d517253 100644
--- a/pkgs/by-name/tr/trezor-suite/package.nix
+++ b/pkgs/by-name/tr/trezor-suite/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "trezor-suite";
-  version = "26.10.3";
+  version = "26.11.2";
 
   suffix =
     {
@@ -20,12 +20,12 @@ let
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   src = fetchurl {
-    url = "https://github.com/trezor/trezor-suite/releases/download/v${version}/Trezor-Suite-${version}-${suffix}.AppImage";
+    url = "https://data.trezor.io/suite/releases/desktop/v${version}/Trezor-Suite-${version}-${suffix}.AppImage";
     hash =
       {
-        # curl -Lfs https://github.com/trezor/trezor-suite/releases/download/v${version}/latest-linux{-arm64,}.yml | grep ^sha512 | sed 's/: /-/'
-        aarch64-linux = "sha512-tB5KN6gV4G/Gegz3t4cdU+ybsKCzeurmJ8RyohlTrSwNMChMlGiLyiuswYAlUM0TDd/DgYwFPuxBufucf7ZYyA==";
-        x86_64-linux = "sha512-tXw9HUCKx5d715ORS0GAoZCHiIQLYLy0tv1xb0PY0h4WZIU4C/tx/FBu14yoEvECr209qCYJuCKC1JGi1cU1Eg==";
+        # curl -Lfs https://data.trezor.io/suite/releases/desktop/latest/latest-linux{-arm64,}.yml | grep sha512 | sed 's/: /-/'
+        aarch64-linux = "sha512-fI3joyc9gklUhugHi/YevkR5am9+EYWWFObjEwLtQi9bVq9bGySwXDc2zeZfJ1yGNL1UFFqZZgoPJNk7JouD+A==";
+        x86_64-linux = "sha512-w9IE1bj13g0hve9gC/ZbnhCBUaKSvRH/FL+OZqeLcgTLXB3z0yqBBkG9ENWiEsP1PJMaLD3j1ZCdzesRNoCFUQ==";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
diff --git a/pkgs/by-name/tr/trezor-suite/update.sh b/pkgs/by-name/tr/trezor-suite/update.sh
index 7afa0854c63a..690050c767dc 100755
--- a/pkgs/by-name/tr/trezor-suite/update.sh
+++ b/pkgs/by-name/tr/trezor-suite/update.sh
@@ -6,8 +6,8 @@ target="$(dirname "$(readlink -f "$0")")/package.nix"
 host="https://data.trezor.io"
 metadata_aarch64=$(curl "$host/suite/releases/desktop/latest/latest-linux-arm64.yml")
 metadata_x64=$(curl "$host/suite/releases/desktop/latest/latest-linux.yml")
-hash_aarch64=$(echo "$metadata_aarch64" | yq .sha512 -r)
-hash_x64=$(echo "$metadata_x64" | yq .sha512 -r)
+hash_aarch64=$(echo "$metadata_aarch64" | yq .files[0].sha512 -r)
+hash_x64=$(echo "$metadata_x64" | yq .files[0].sha512 -r)
 version=$(echo "$metadata_x64" | yq .version -r)
 
 sed -i "s@version = .*;@version = \"$version\";@g" "$target"
