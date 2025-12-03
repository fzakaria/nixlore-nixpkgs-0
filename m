From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] geoserver: update source urls
Date: Wed, 03 Dec 2025 09:05:48 +0000
Message-ID: <467409.patch.1addbf8762a1@nixpkgs.nixlore.dev>
In-Reply-To: <467409@nixpkgs.nixlore.dev>
References: <467409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467409/commits/1addbf8762a1287bbf662138af9b4882b26e6711
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoserver/extensions.nix | 2 +-
 pkgs/by-name/ge/geoserver/update.sh      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geoserver/extensions.nix b/pkgs/by-name/ge/geoserver/extensions.nix
index 85c30ddd24de..0e40d28c82f4 100644
--- a/pkgs/by-name/ge/geoserver/extensions.nix
+++ b/pkgs/by-name/ge/geoserver/extensions.nix
@@ -21,7 +21,7 @@ let
       inherit buildInputs version;
 
       src = fetchzip {
-        url = "mirror://sourceforge/geoserver/GeoServer/${version}/extensions/geoserver-${version}-${name}-plugin.zip";
+        url = "https://sourceforge.net/projects/geoserver/files/GeoServer/${version}/extensions/geoserver-${version}-${name}-plugin.zip";
         inherit hash;
         # We expect several files.
         stripRoot = false;
diff --git a/pkgs/by-name/ge/geoserver/update.sh b/pkgs/by-name/ge/geoserver/update.sh
index a172161e1a91..133519136043 100755
--- a/pkgs/by-name/ge/geoserver/update.sh
+++ b/pkgs/by-name/ge/geoserver/update.sh
@@ -32,7 +32,7 @@ fi
 
 for EXT_NAME in "${EXT_NAMES[@]}"; do
   echo "Updating extension $EXT_NAME..."
-  URL="mirror://sourceforge/geoserver/GeoServer/${UPDATE_NIX_NEW_VERSION}/extensions/geoserver-${UPDATE_NIX_NEW_VERSION}-${EXT_NAME}-plugin.zip"
+  URL="https://sourceforge.net/projects/geoserver/files/GeoServer/${UPDATE_NIX_NEW_VERSION}/extensions/geoserver-${UPDATE_NIX_NEW_VERSION}-${EXT_NAME}-plugin.zip"
   HASH=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --unpack "$URL")")
   sed -i "s@version = \".*\"; # $EXT_NAME@version = \"$UPDATE_NIX_NEW_VERSION\"; # $EXT_NAME@" ./extensions.nix
   sed -i "s@hash = \".*\"; # $EXT_NAME@hash = \"$HASH\"; # $EXT_NAME@" ./extensions.nix
