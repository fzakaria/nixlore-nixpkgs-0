From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-swiftpm-deps: support artifact bundle binary targets
Date: Sun, 22 Nov 2026 06:53:00 +0000
Message-ID: <591614.patch.4604edc332a0@nixpkgs.nixlore.dev>
In-Reply-To: <591614@nixpkgs.nixlore.dev>
References: <591614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591614/commits/4604edc332a011f8d35c156536139f7dec493ecc
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 doc/languages-frameworks/swift.section.md     |  2 +-
 .../prefetch-swiftpm-deps.sh                  | 24 ++++++++++++-------
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 08e9c4443d69..8f986586f56c 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -64,7 +64,7 @@ While `swiftpm2nix` is not deprecated, using `fetchSwiftPMDeps` is preferred bec
 
 ### Packaging with `fetchSwiftPMDeps` {#ssec-swift-packaging-with-fetch-swiftpm-deps}
 
-Swift provides a fetcher that will download all of your dependencies, and the XCFramework binary targets they declare, based on the `Package.resolved` shipped by your package.
+Swift provides a fetcher that will download all of your dependencies, and the XCFramework and artifact bundle binary targets they declare, based on the `Package.resolved` shipped by your package.
 If your package does not ship one, you will have to generate it yourself and provide it with your package.
 Otherwise, set `swiftpmDeps` as follows:
 
diff --git a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
index 2882364c6a1a..be7d638f7f66 100644
--- a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
+++ b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
@@ -44,7 +44,7 @@ fi
 
 fetchBinaryTargets() {
   local name=$1 location=$2 identity=$3
-  local scratch target url checksum dir xcframework
+  local scratch target url checksum dir artifact kind
   scratch=$(mktemp -d)
 
   HOME=$scratch swift-package --disable-sandbox --package-path "$dest/Packages/$name" --scratch-path "$scratch/build" dump-package \
@@ -59,18 +59,26 @@ fetchBinaryTargets() {
     unzip -q "$scratch/$target.zip" -d "$dir"
     rm -rf "$dir/__MACOSX"
 
-    xcframework=$(find "$dir" -mindepth 1 -maxdepth 1 -name '*.xcframework' -printf '%f')
-    if [ -z "$xcframework" ]; then
-      echo "$name: binary target $target is not an XCFramework, which fetchSwiftPMDeps does not support" >&2
-      exit 1
-    fi
+    artifact=$(find "$dir" -mindepth 1 -maxdepth 1 \( -name '*.xcframework' -o -name '*.artifactbundle' \) -printf '%f')
+    case $artifact in
+      *.xcframework)
+        kind='{ "xcframework": { } }'
+        ;;
+      *.artifactbundle)
+        kind=$(jq '{ "typedArtifactsArchive": { "_0": [ .artifacts[].type ] } }' "$dir/$artifact/info.json")
+        ;;
+      *)
+        echo "$name: binary target $target is neither an XCFramework nor an artifact bundle" >&2
+        exit 1
+        ;;
+    esac
 
     jq --null-input --compact-output --sort-keys \
       --arg name "$name" --arg location "$location" --arg identity "$identity" \
       --arg target "$target" --arg url "$url" --arg checksum "$checksum" \
-      --arg path "artifacts/$name/$target/$xcframework" '
+      --arg path "artifacts/$name/$target/$artifact" --argjson kind "$kind" '
         {
-            "kind": { "xcframework": { } },
+            "kind": $kind,
             "packageRef": {
                 "identity": $name,
                 "kind": "remoteSourceControl",
