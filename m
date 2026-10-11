From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tdarr: 2.87.01 -> 3.06.00
Date: Sun, 11 Oct 2026 07:13:06 +0000
Message-ID: <572724.patch.5f9d013a8c91@nixpkgs.nixlore.dev>
In-Reply-To: <572724@nixpkgs.nixlore.dev>
References: <572724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572724/commits/5f9d013a8c913ca0c707757948bc1d69103553a7
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdarr/common.nix       | 8 ++++++--
 pkgs/by-name/td/tdarr/node.nix         | 6 +++---
 pkgs/by-name/td/tdarr/server.nix       | 6 +++---
 pkgs/by-name/td/tdarr/update-hashes.sh | 8 ++------
 4 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/td/tdarr/common.nix b/pkgs/by-name/td/tdarr/common.nix
index 66a71af14efc..60aba5dfc418 100644
--- a/pkgs/by-name/td/tdarr/common.nix
+++ b/pkgs/by-name/td/tdarr/common.nix
@@ -103,7 +103,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "2.87.01";
+  version = "3.06.00";
 
   src = fetchzip {
     url = "https://storage.tdarr.io/versions/${finalAttrs.version}/${platform}/${componentName}.zip";
@@ -143,13 +143,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "#!/usr/bin/perl" "#!${perl}/bin/perl"
 
     # * exiftool-vendored checks for /usr/bin/perl existence; when missing (NixOS), it sets ignoreShebang=true which breaks spawn by using shell:true with an env lacking PATH. Since we patched the shebang, force ignoreShebang to false.
-    substituteInPlace node_modules/exiftool-vendored/dist/ExifTool.js \
+    substituteInPlace node_modules/exiftool-vendored/index.js \
       --replace-fail '!_fs.existsSync("/usr/bin/perl")' 'false'
 
     # * Substitute in nixpkgs version of pnpm as autopatchelf breaks the bundled copy see: https://github.com/NixOS/nixpkgs/issues/544841
     rm ./runtime/pnpm
     makeWrapper ${pnpm_10}/bin/pnpm ./runtime/pnpm \
       --prefix PATH : ${lib.makeBinPath [ nodejs ]}
+
+    # * replace in-built node runtime with vendored node_js
+    rm ./runtime/${componentName}_Runtime
+    ln -s ${lib.getExe nodejs} ./runtime/${componentName}_Runtime
   '';
 
   preInstall = ''
diff --git a/pkgs/by-name/td/tdarr/node.nix b/pkgs/by-name/td/tdarr/node.nix
index 89fac1ef1c5b..84e860ad7409 100644
--- a/pkgs/by-name/td/tdarr/node.nix
+++ b/pkgs/by-name/td/tdarr/node.nix
@@ -5,9 +5,9 @@ callPackage ./common.nix { } {
   component = "node";
 
   hashes = {
-    linux_x64 = "sha256-F7P0DZ4J10cgwbME1qcWYnJcMlcsALJ+z6u/eVTv5g0=";
-    linux_arm64 = "sha256-oKapd+SjpercZecXCjojbsjHem5oWxctycj/woD0Bwc=";
-    darwin_arm64 = "sha256-muqjEYYTDckM8FesRrE8rAxPOIzMyLcnXOSGcfKfw5Y=";
+    linux_x64 = "sha256-sUZgyPraowXzPawQcSKAFPDYijdxWr4hAn8I8YGk6X0=";
+    linux_arm64 = "sha256-QBMYIBK3x9Getjg+vt8ZH9vLdZaFVSqVrat3RxOGJCw=";
+    darwin_arm64 = "sha256-+HM6Hxy97zn5Id20cz13fLlATQLUoUxO/sWVBjV9tq4=";
   };
 
   includeInPath = [ ccextractor ];
diff --git a/pkgs/by-name/td/tdarr/server.nix b/pkgs/by-name/td/tdarr/server.nix
index 873a4afa89df..989da0e5a386 100644
--- a/pkgs/by-name/td/tdarr/server.nix
+++ b/pkgs/by-name/td/tdarr/server.nix
@@ -5,9 +5,9 @@ callPackage ./common.nix { } {
   component = "server";
 
   hashes = {
-    linux_x64 = "sha256-dAXcBPJ8wOxx4gg50mN6nEgUcDqEOn17eByX2FvphrQ=";
-    linux_arm64 = "sha256-MDDhkSmMTiOEezKpInR86TItkVnX20IKblUf2JUKnKg=";
-    darwin_arm64 = "sha256-NNEvCFZvPJFy6Elh7voeSe847bGVJpnOt/ac5nLEy7Y=";
+    linux_x64 = "sha256-ZyWs710xd34+fj2jCRKIJGe6by6Id3vlIy/golumi0o=";
+    linux_arm64 = "sha256-cmhRNZJTflRS3eFGFXTnbX3d8NfOUzXxzG5XWNl5iPM=";
+    darwin_arm64 = "sha256-A+W/hTELVm8aVUvhN49NO5KbI88MmJsH2ktre4GTM3s=";
   };
 
   includeInPath = [ ccextractor ];
diff --git a/pkgs/by-name/td/tdarr/update-hashes.sh b/pkgs/by-name/td/tdarr/update-hashes.sh
index 24f2611ed4a3..12b4db179c97 100755
--- a/pkgs/by-name/td/tdarr/update-hashes.sh
+++ b/pkgs/by-name/td/tdarr/update-hashes.sh
@@ -48,13 +48,11 @@ fetch_and_convert() {
 echo "Fetching hashes for server version $LATEST_VERSION..." >&2
 server_linux_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_x64/Tdarr_Server.zip")
 server_linux_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_arm64/Tdarr_Server.zip")
-server_darwin_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_x64/Tdarr_Server.zip")
 server_darwin_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_arm64/Tdarr_Server.zip")
 
 echo "Fetching hashes for node version $LATEST_VERSION..." >&2
 node_linux_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_x64/Tdarr_Node.zip")
 node_linux_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_arm64/Tdarr_Node.zip")
-node_darwin_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_x64/Tdarr_Node.zip")
 node_darwin_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_arm64/Tdarr_Node.zip")
 
 # Update common.nix version
@@ -71,12 +69,11 @@ echo "Updated version in $COMMON_FILE" >&2
 
 # Update server.nix hashes
 tmpfile=$(mktemp)
-awk -v lx64="$server_linux_x64" -v la64="$server_linux_arm64" -v dx64="$server_darwin_x64" -v da64="$server_darwin_arm64" '
+awk -v lx64="$server_linux_x64" -v la64="$server_linux_arm64" -v da64="$server_darwin_arm64" '
 /^  hashes = {$/ {
     print $0
     getline; print "    linux_x64 = \"" lx64 "\";"
     getline; print "    linux_arm64 = \"" la64 "\";"
-    getline; print "    darwin_x64 = \"" dx64 "\";"
     getline; print "    darwin_arm64 = \"" da64 "\";"
     getline; print $0
     next
@@ -88,12 +85,11 @@ echo "Updated hashes in $SERVER_FILE" >&2
 
 # Update node.nix hashes
 tmpfile=$(mktemp)
-awk -v lx64="$node_linux_x64" -v la64="$node_linux_arm64" -v dx64="$node_darwin_x64" -v da64="$node_darwin_arm64" '
+awk -v lx64="$node_linux_x64" -v la64="$node_linux_arm64" -v da64="$node_darwin_arm64" '
 /^  hashes = {$/ {
     print $0
     getline; print "    linux_x64 = \"" lx64 "\";"
     getline; print "    linux_arm64 = \"" la64 "\";"
-    getline; print "    darwin_x64 = \"" dx64 "\";"
     getline; print "    darwin_arm64 = \"" da64 "\";"
     getline; print $0
     next
