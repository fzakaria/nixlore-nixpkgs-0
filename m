From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: 2025.3 -> 2025.9
Date: Tue, 23 Sep 2025 15:55:25 +0000
Message-ID: <445572.patch.b3df7133ede1@nixpkgs.nixlore.dev>
In-Reply-To: <445572@nixpkgs.nixlore.dev>
References: <445572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445572/commits/b3df7133ede1a81c9c8efb117c010d23a66eb976
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-vpn/package.nix |  7 ++++---
 pkgs/by-name/mu/mullvad-vpn/update.sh   | 16 +++++++---------
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 94000803e2f7..e0b25a02a1bf 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -67,7 +67,7 @@ let
     systemd
   ];
 
-  version = "2025.7";
+  version = "2025.9";
 
   selectSystem =
     attrs:
@@ -79,8 +79,8 @@ let
   };
 
   hash = selectSystem {
-    x86_64-linux = "sha256-wKmwCLF+H/ByZFYGQMEJT6gmAt2Aa0vZalqaMptPjhU=";
-    aarch64-linux = "sha256-lsHpbxVxThxi+eKY+9c7VcXlDdxBTds6NQKrS0rxt34=";
+    x86_64-linux = "sha256-ao/NuZB4b6eS+/+Di+2SdymC/wEVYoqFwQ9iXx4n0Pg=";
+    aarch64-linux = "sha256-mzQrFoX5jRvvSoeXSw4YBmv1dNg5wgOBidR5Fm8Sb2k=";
   };
 in
 
@@ -155,6 +155,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://github.com/mullvad/mullvadvpn-app";
     description = "Client for Mullvad VPN";
+    mainProgram = "mullvad-vpn";
     changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${version}/CHANGELOG.md";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/by-name/mu/mullvad-vpn/update.sh b/pkgs/by-name/mu/mullvad-vpn/update.sh
index 97a6e2a44845..85cbbb747727 100755
--- a/pkgs/by-name/mu/mullvad-vpn/update.sh
+++ b/pkgs/by-name/mu/mullvad-vpn/update.sh
@@ -1,24 +1,19 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused gawk jq nix-prefetch
+#!nix-shell -i bash -p curl gnused gawk jq nix-prefetch-scripts
 
 set -euo pipefail
 
 ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/default.nix"
+NIX_DRV="$ROOT/package.nix"
 if [ ! -f "$NIX_DRV" ]; then
-  echo "ERROR: cannot find default.nix in $ROOT"
+  echo "ERROR: cannot find package.nix in $ROOT"
   exit 1
 fi
 
 fetch_arch() {
   VER="$1"; ARCH="$2"
   URL="https://github.com/mullvad/mullvadvpn-app/releases/download/${VER}/MullvadVPN-${VER}_${ARCH}.deb"
-  nix-prefetch "{ stdenv, fetchzip }:
-stdenv.mkDerivation rec {
-  pname = \"mullvad-vpn\"; version = \"${VER}\";
-  src = fetchurl { url = \"$URL\"; };
-}
-"
+  nix-prefetch-url --type sha256 "$URL"
 }
 
 replace_sha() {
@@ -30,7 +25,10 @@ MULLVAD_VER=$(curl -s https://api.mullvad.net/app/v1/releases/linux/2022.5 | jq
 MULLVAD_LINUX_X64_SHA256=$(fetch_arch "$MULLVAD_VER" "amd64")
 MULLVAD_LINUX_AARCH64_SHA256=$(fetch_arch "$MULLVAD_VER" "arm64")
 
+# update version in package.nix
 sed -i "s/version = \".*\"/version = \"$MULLVAD_VER\"/" "$NIX_DRV"
 
+# update hashes
 replace_sha "x86_64-linux" "$MULLVAD_LINUX_X64_SHA256"
 replace_sha "aarch64-linux" "$MULLVAD_LINUX_AARCH64_SHA256"
+replace_sha "aarch64-linux" "$MULLVAD_LINUX_AARCH64_SHA256"
