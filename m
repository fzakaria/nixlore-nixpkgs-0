From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] raycast: improve update script
Date: Sun, 23 Aug 2026 21:45:36 +0000
Message-ID: <555865.patch.4496db9286c5@nixpkgs.nixlore.dev>
In-Reply-To: <555865@nixpkgs.nixlore.dev>
References: <555865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555865/commits/4496db9286c50cbaaa26b3844a040303626b3ecc
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Raycast's arm64 download redirect instead of the obsolete universal v1
release feed
---
 pkgs/by-name/ra/raycast/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 08367d5d6ca1..2448f1990245 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -5,7 +5,6 @@
   writeShellApplication,
   cacert,
   curl,
-  jq,
   openssl,
   undmg,
 }:
@@ -48,19 +47,20 @@ stdenvNoCC.mkDerivation {
     runtimeInputs = [
       cacert
       curl
-      jq
       openssl
     ];
     text = ''
-      url=$(curl --silent "https://releases.raycast.com/releases/latest?build=universal")
-      version=$(echo "$url" | jq -r '.version')
-
-      arm_url="https://releases.raycast.com/releases/$version/download?build=arm"
-      arm_hash="sha256-$(curl -sL "$arm_url" | openssl dgst -sha256 -binary | openssl base64)"
+      download_url="https://x.raycast-releases.com/download?platform=macos&architecture=arm64"
+      url=$(curl --fail --silent --show-error --head --output /dev/null --write-out '%{redirect_url}' "$download_url")
+      filename="''${url##*/}"
+      version="''${filename#Raycast_}"
+      version="''${version%%_*}"
+      hash="sha256-$(curl --fail --silent --show-error --location "$url" | openssl dgst -sha256 -binary | openssl base64)"
 
       sed -i -E \
-        -e 's|(version = )"[0-9]+\.[0-9]+\.[0-9]+";|\1"'"$version"'";|' \
-        -e '/src = fetchurl/,/};/ s|(hash = )"sha256-[A-Za-z0-9+/]+=";|\1"'"$arm_hash"'";|' \
+        -e 's|(version = )"[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+";|\1"'"$version"'";|' \
+        -e 's|url = "https://x-r2\.raycast-releases\.com/Raycast_[^"]*_arm64\.dmg";|url = "'"$url"'";|' \
+        -e 's|(hash = )"sha256-[A-Za-z0-9+/]+=";|\1"'"$hash"'";|' \
         ./pkgs/by-name/ra/raycast/package.nix
     '';
   });
