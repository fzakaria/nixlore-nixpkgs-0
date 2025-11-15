From: "Michael Livshin" <mlivshin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urbit: 3.5 -> 4.2
Date: Sat, 15 Nov 2025 19:57:13 +0000
Message-ID: <462029.patch.aa20aae2b17d@nixpkgs.nixlore.dev>
In-Reply-To: <462029@nixpkgs.nixlore.dev>
References: <462029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462029/commits/aa20aae2b17d1d8a1ded8d4e2a66f3d1f465520b
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urbit/package.nix   | 21 +++++++++------
 pkgs/by-name/ur/urbit/update-bin.sh | 41 +++++++++++++----------------
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ur/urbit/package.nix b/pkgs/by-name/ur/urbit/package.nix
index 5a7abb39af92..6707372079f8 100644
--- a/pkgs/by-name/ur/urbit/package.nix
+++ b/pkgs/by-name/ur/urbit/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchzip,
+  fetchurl,
 }:
 
 let
@@ -11,22 +11,27 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "urbit";
-  version = "3.5";
+  version = "4.2";
 
-  src = fetchzip {
+  src = fetchurl {
     url = "https://github.com/urbit/vere/releases/download/vere-v${finalAttrs.version}/${platform}.tgz";
     sha256 =
       {
-        x86_64-linux = "sha256-eB80GuyNuVZbBsyNnek8UCtquZbNt5G4Co7IKqq7aeI=";
-        aarch64-linux = "sha256-imbzAsjjznLuxee9mWXpsG/dKEJxdEOTw+JFc4DbQ2Q=";
-        x86_64-darwin = "sha256-0c1ewdrVsfSUivrcLwVuxZdcyrOAKXF7P9W+B7o5aNU=";
-        aarch64-darwin = "sha256-j8PJ04zRz2sZdpetLyzwRasj0CkiRGY+GvzWXG90IaE=";
+        x86_64-linux = "0cmgm0cjcj0089dd7dnncl5lhw6ji669byjbzd72va51abdirnkq";
+        aarch64-linux = "1il2khylsxj3k757f401ph5g1sx6f4y85p87bzwgaksdb4nkq6mi";
+        x86_64-darwin = "1p09y7c81m3mx9cm0689jbg1daz0xpr2p2bzqfnnlgzjlmi9x794";
+        aarch64-darwin = "1gy64mhvk8450mv2abjc62c2sh0b1criiwrdmyj8kyfv4qpiqyc8";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
   };
 
+  unpackPhase = ''
+    mkdir src
+    tar -C src -xf $src
+  '';
+
   postInstall = ''
-    install -m755 -D vere-v${finalAttrs.version}-${platform} $out/bin/urbit
+    install -m755 -D src/vere-v${finalAttrs.version}-${platform} $out/bin/urbit
   '';
 
   passthru.updateScript = ./update-bin.sh;
diff --git a/pkgs/by-name/ur/urbit/update-bin.sh b/pkgs/by-name/ur/urbit/update-bin.sh
index b7c4af1028e1..d8cc7deb9bb8 100755
--- a/pkgs/by-name/ur/urbit/update-bin.sh
+++ b/pkgs/by-name/ur/urbit/update-bin.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts nix-prefetch
+#!nix-shell -i bash -p curl
 
 set -euo pipefail
 
@@ -10,31 +10,26 @@ if [ ! -f "$NIX_DRV" ]; then
   exit 1
 fi
 
-fetch_arch() {
-  VER="$1"; ARCH="$2"
-  URL="https://github.com/urbit/vere/releases/download/vere-v${VER}/${ARCH}.tgz";
-  nix-prefetch "{ stdenv, fetchzip }:
-stdenv.mkDerivation rec {
-  pname = \"vere\"; version = \"${VER}\";
-  src = fetchzip { url = \"$URL\"; };
-}
-"
-}
+VERSION=$(curl https://bootstrap.urbit.org/vere/live/last)
 
-replace_sha() {
-  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+prefetch() {
+  nix-prefetch-url "https://github.com/urbit/vere/releases/download/vere-v${VERSION}/$1.tgz"
 }
 
-VERE_VER=$(curl https://bootstrap.urbit.org/vere/live/last)
+LINUX_AARCH64_SHA256=$(prefetch "linux-aarch64")
+LINUX_X64_SHA256=$(prefetch "linux-x86_64")
+DARWIN_AARCH64_SHA256=$(prefetch "macos-aarch64")
+DARWIN_X64_SHA256=$(prefetch "macos-x86_64")
 
-VERE_LINUX_AARCH64_SHA256=$(fetch_arch "$VERE_VER" "linux-aarch64")
-VERE_LINUX_X64_SHA256=$(fetch_arch "$VERE_VER" "linux-x86_64")
-VERE_DARWIN_AARCH64_SHA256=$(fetch_arch "$VERE_VER" "macos-aarch64")
-VERE_DARWIN_X64_SHA256=$(fetch_arch "$VERE_VER" "macos-x86_64")
+sed -i "s/version = \".*\"/version = \"$VERSION\"/" "$NIX_DRV"
 
-sed -i "s/version = \".*\"/version = \"$VERE_VER\"/" "$NIX_DRV"
+replace-sha256() {
+  local platform=$1
+  local sha256=$2
+  sed -i "s#${platform} = \"[^\"]*\"#${platform} = \"${sha256}\"#" "$NIX_DRV"
+}
 
-replace_sha "aarch64-linux" "$VERE_LINUX_AARCH64_SHA256"
-replace_sha "x86_64-linux" "$VERE_LINUX_X64_SHA256"
-replace_sha "aarch64-darwin" "$VERE_DARWIN_AARCH64_SHA256"
-replace_sha "x86_64-darwin" "$VERE_DARWIN_X64_SHA256"
+replace-sha256 "aarch64-linux" "$LINUX_AARCH64_SHA256"
+replace-sha256 "x86_64-linux" "$LINUX_X64_SHA256"
+replace-sha256 "aarch64-darwin" "$DARWIN_AARCH64_SHA256"
+replace-sha256 "x86_64-darwin" "$DARWIN_X64_SHA256"
