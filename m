From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arq: 7.35.1 -> 7.38.1
Date: Fri, 27 Feb 2026 22:40:42 +0000
Message-ID: <495009.patch.ad768ac55833@nixpkgs.nixlore.dev>
In-Reply-To: <495009@nixpkgs.nixlore.dev>
References: <495009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495009/commits/ad768ac558330efec4a58de39c5a92e9877e39f2
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add passthru.updateScript
---
 pkgs/by-name/ar/arq/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arq/package.nix b/pkgs/by-name/ar/arq/package.nix
index ebb4d426fb06..b7125eb99e3e 100644
--- a/pkgs/by-name/ar/arq/package.nix
+++ b/pkgs/by-name/ar/arq/package.nix
@@ -4,15 +4,16 @@
   fetchurl,
   cpio,
   xar,
+  writeScript,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arq";
-  version = "7.35.1";
+  version = "7.38.1";
 
   src = fetchurl {
     url = "https://www.arqbackup.com/download/arqbackup/Arq${finalAttrs.version}.pkg";
-    hash = "sha256-xkrWH2r3DaxsBBdyu0Wj/qzjJaa9DTZCzEaB/nb2WyY=";
+    hash = "sha256-RzG1eQybZxXbgWVkeCdIkEE6qaxzDIZ0kaR35sYUv0o=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +40,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # Arq is notarized
   dontFixup = true;
 
+  passthru.updateScript = writeScript "update.sh" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl coreutils common-updater-scripts
+    set -eu -o pipefail
+
+    url="https://www.arqbackup.com/download/arqbackup/arq${lib.versions.major finalAttrs.version}_release_notes.html"
+    release_notes="$(curl -sSL "$url")"
+    version="$(echo "$release_notes" | grep -oP "Version\s+v?\K(\d+(?:\.\d+)+)" -m 1)"
+
+    hash_base16="$(echo "$release_notes" | grep -oP "SHA(2-)?256\(\S+\)\= \K[0-9a-f]{64}" -m 1)"
+    hash="$(nix-hash --to-sri --type sha256 "$hash_base16")"
+
+    update-source-version ${finalAttrs.pname} "$version" "$hash" --print-changes
+  '';
+
   meta = {
     changelog = "https://www.arqbackup.com/download/arqbackup/arq7_release_notes.html";
     description = "Multi-cloud backup software for your Macs";
