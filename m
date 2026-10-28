From: "Evert Provoost" <evert@eprovst.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] multiviewer-for-f1: fix update script
Date: Wed, 28 Oct 2026 09:42:47 +0000
Message-ID: <579987.patch.9d92bfe16dbf@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987/commits/9d92bfe16dbf57ce3e5291b564c1099504815a18
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Format of download URLs changed.
---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index e3a238e5c1ac..1907bf4f011c 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -30,15 +30,12 @@
   libxcb,
   writeScript,
 }:
-let
-  id = "518116281";
-in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "multiviewer-for-f1";
   version = "2.8.4";
 
   src = fetchurl {
-    url = "https://releases.multiviewer.app/download/${id}/multiviewer_${finalAttrs.version}_amd64.deb";
+    url = "https://releases.multiviewer.app/download/518116281/multiviewer_2.8.4_amd64.deb";
     hash = "sha256-CTaFtxoV8XEBhD9b8dPLPqHloc1MoHKuEBYt7EJy9U0=";
   };
 
@@ -104,11 +101,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     set -eu -o pipefail
 
     # Get latest API for packages, store so we only make one request
-    latest=$(curl -s "https://api.multiviewer.app/api/v1/releases/latest/")
+    latest=$(curl -s "https://api.multiviewer.app/api/v1/releases/latest?channel=stable")
 
     # From the downloaded JSON extract the url, version and id
     link=$(echo $latest | jq -r '.downloads[] | select(.platform=="linux_deb").url')
-    id=$(echo $latest | jq -r '.downloads[] | select(.platform=="linux_deb").id')
     version=$(echo $latest | jq -r '.version')
 
     if [ "$version" != "${finalAttrs.version}" ]
@@ -116,9 +112,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       # Pre-calculate package hash
       hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url --type sha256 $link))
 
-      # Update ID and version in source
-      sed -i "s/id = \"[0-9]*\"/id = \"$id\"/" ${__curPos.file}
-      update-source-version ${finalAttrs.pname} "$version" "$hash" --system=x86_64-linux
+      # Update URL and version in source
+      update-source-version ${finalAttrs.pname} "$version" "$hash" "$link" --system=x86_64-linux
     fi
   '';
 
