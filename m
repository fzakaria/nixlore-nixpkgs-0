From: "Sebastien Bariteau" <numkem@numkem.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix update script
Date: Sun, 03 Aug 2025 01:21:07 +0000
Message-ID: <430504.patch.55fe2325034f@nixpkgs.nixlore.dev>
In-Reply-To: <430504@nixpkgs.nixlore.dev>
References: <430504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430504/commits/55fe2325034f8b91d753b24ef748321c1c8e2710
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh
index fb6f3d47daf7..612ccadde5ba 100755
--- a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts coreutils grep jq squashfsTools
+#!nix-shell -i bash -p common-updater-scripts coreutils gnugrep jq squashfsTools
 
 set -eu -o pipefail
 
@@ -18,7 +18,7 @@ function update_source() {
   local url=$(echo $selectedRelease | jq -r '.download.url')
   source="$(nix-prefetch-url "$url")"
   hash=$(nix-hash --to-sri --type sha256 "$source")
-  update-source-version vivaldi-ffmpeg-codecs "$version" "$hash" "$url" --ignore-same-version --system=$platform --source-key="sources.$platform"
+  update-source-version vivaldi-ffmpeg-codecs "$version" "$hash" "$url" --ignore-same-version --system=$platform --source-key="sources.$platform" --file "package.nix"
 }
 
 x86Release="$(echo $STABLE_RELEASES | jq 'select(.channel.architecture=="amd64")')"
@@ -26,7 +26,7 @@ x86CodecVersion=$(max_version "$x86Release")
 arm64Release="$(echo $STABLE_RELEASES | jq -r 'select(.channel.architecture=="arm64")')"
 arm64CodecVersion=$(max_version "$arm64Release")
 
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; vivaldi-ffmpeg-codecs.version or (lib.getVersion vivaldi-ffmpeg-codecs)" | tr -d '"')
+currentVersion=$(grep 'version =' ./package.nix | cut -d '"' -f 2)
 
 if [[ "$currentVersion" == "$x86CodecVersion" ]]; then
   exit 0
