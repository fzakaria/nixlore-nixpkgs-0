From: "Evert Provoost" <evert.provoost@kuleuven.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiviewer-for-f1: fix updateScript
Date: Sat, 07 Mar 2026 00:26:28 +0000
Message-ID: <497406.patch.69f9fe2c66ba@nixpkgs.nixlore.dev>
In-Reply-To: <497406@nixpkgs.nixlore.dev>
References: <497406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497406/commits/69f9fe2c66ba3e83d675c7fd562c3e44495605bd
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: babeuh <babeuh@rlglr.fr>
---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index c1eb6b9a6203..ffc05433cd5b 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -100,7 +100,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru.updateScript = writeScript "update-multiviewer-for-f1" ''
     #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl common-updater-scripts
+    #!nix-shell -i bash -p curl jq common-updater-scripts
     set -eu -o pipefail
 
     # Get latest API for packages, store so we only make one request
@@ -114,10 +114,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     if [ "$version" != "${finalAttrs.version}" ]
     then
       # Pre-calculate package hash
-      hash=$(nix-prefetch-url --type sha256 $link)
+      hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url --type sha256 $link))
 
       # Update ID and version in source
-      update-source-version ${finalAttrs.pname} "$id" --version-key=id
+      sed -i "s/id = \"[0-9]*\"/id = \"$id\"/" ${__curPos.file}
       update-source-version ${finalAttrs.pname} "$version" "$hash" --system=x86_64-linux
     fi
   '';
