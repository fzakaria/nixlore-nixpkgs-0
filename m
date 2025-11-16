From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nwjs: add updateScript, drop 32-bit support
Date: Sun, 16 Nov 2025 14:36:16 +0000
Message-ID: <462257.patch.78bfe643efcb@nixpkgs.nixlore.dev>
In-Reply-To: <462257@nixpkgs.nixlore.dev>
References: <462257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462257/commits/78bfe643efcbe690c634c818ad9fd2341ce7405c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix | 56 ++++++++++++++++++++++++++++----
 1 file changed, 50 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index e577bf516dfb..184b032625dc 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -46,10 +46,12 @@
   libxcomposite,
   libx11,
   libxshmfence,
+  writeScript,
 }:
 
 let
-  bits = if stdenv.hostPlatform.is64bit then "x64" else "ia32";
+  bits =
+    if stdenv.hostPlatform.is64bit then "x64" else throw "NW.js no longer supports 32-bit Linux.";
 
   nwEnv = buildEnv {
     name = "nwjs-env";
@@ -113,13 +115,9 @@ stdenv.mkDerivation (finalAttrs: {
     in
     fetchurl {
       url = "https://dl.nwjs.io/v${finalAttrs.version}/nwjs-${flavor}v${finalAttrs.version}-linux-${bits}.tar.gz";
-      # TODO: Write an update script to update all 4 hashes.
-      # nixpkgs-update: no auto update
       hash =
         {
-          "sdk-ia32" = "sha256-uzDbEq2vNC+fm95Co3lnQX7mrUXsIDWFoa0osWCn3EM=";
           "sdk-x64" = "sha256-jWw5kXYGxu7oen8fK2Q58QPhiBRC6H2ibGXkeUFW2pI=";
-          "ia32" = "sha256-oODdSKNlOPSLD9vAqRwYcAgH6mumyOB5Fp6G9ifSgok=";
           "x64" = "sha256-WhHV+xj2ngEz+i1ipBhwZD9b0EF/hdi8gMBZw5qYRGA=";
         }
         ."${flavor + bits}";
@@ -163,11 +161,57 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeScript "update-nwjs" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq gnused nix
+
+    set -euo pipefail
+
+    # NW.js does not use GitHub releases. Fetch from their official registry.
+    VERSION_TAG=$(curl -s https://nwjs.io/versions.json | jq -r .latest)
+    VERSION="''${VERSION_TAG#v}"
+
+    if [ -z "$VERSION" ] || [ "$VERSION" = "null" ]; then
+        echo "Failed to fetch version from nwjs.io/versions.json" >&2
+        exit 1
+    fi
+
+    FILE="pkgs/by-name/nw/nwjs/package.nix"
+    if [ ! -f "$FILE" ]; then
+        FILE=$(nix-instantiate --eval --strict -A nwjs.meta.position | sed -re 's/^"(.*):[0-9]+"$/\1/')
+    fi
+
+    CURRENT_VERSION=$(grep 'version = "' "$FILE" | sed -n 's/.*version = "\([^"]*\)".*/\1/p' | head -n1)
+
+    if [[ "$VERSION" == "$CURRENT_VERSION" ]]; then
+        echo "nwjs is already up to date ($VERSION)"
+        exit 0
+    fi
+
+    echo "Updating nwjs from $CURRENT_VERSION to $VERSION"
+
+    for flavor in "" "sdk-"; do
+        for bits in "x64"; do
+            URL="https://dl.nwjs.io/v''${VERSION}/nwjs-''${flavor}v''${VERSION}-linux-''${bits}.tar.gz"
+            echo "Prefetching ''${flavor}''${bits}..."
+
+            HASH=$(nix hash to-sri --type sha256 $(nix-prefetch-url --unpack "$URL" 2>/dev/null))
+
+            # Replace the hash inline
+            sed -i -e "s|\"''${flavor}''${bits}\" = \"[^\"]*\";|\"''${flavor}''${bits}\" = \"$HASH\";|" "$FILE"
+        done
+    done
+
+    # Update version string
+    sed -i -e "s|version = \"$CURRENT_VERSION\";|version = \"$VERSION\";|" "$FILE"
+
+    echo "Successfully updated to $VERSION"
+  '';
+
   meta = {
     description = "App runtime based on Chromium and node.js";
     homepage = "https://nwjs.io/";
     platforms = [
-      "i686-linux"
       "x86_64-linux"
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
