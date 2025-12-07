From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiviewer-for-f1: modernize
Date: Sun, 07 Dec 2025 21:17:59 +0000
Message-ID: <468789.patch.9be1cf8d3738@nixpkgs.nixlore.dev>
In-Reply-To: <468789@nixpkgs.nixlore.dev>
References: <468789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468789/commits/9be1cf8d373872ae38c04ca173615a456bb3bb74
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matteo Pacini <m+github@matteopacini.me>
---
 .../by-name/mu/multiviewer-for-f1/package.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 7430f7a3e97f..5eeeae31c7ea 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -27,13 +27,13 @@
 let
   id = "305607196";
 in
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "multiviewer-for-f1";
   version = "2.3.0";
 
   src = fetchurl {
-    url = "https://releases.multiviewer.dev/download/${id}/multiviewer_${version}_amd64.deb";
-    sha256 = "sha256-Uc4db2o4XBV9eRNugxS6pA9Z5YhjY5QnEkwOICXmUwc=";
+    url = "https://releases.multiviewer.dev/download/${id}/multiviewer_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-Uc4db2o4XBV9eRNugxS6pA9Z5YhjY5QnEkwOICXmUwc=";
   };
 
   nativeBuildInputs = [
@@ -105,24 +105,24 @@ stdenvNoCC.mkDerivation rec {
     id=$(echo $latest | jq -r '.downloads[] | select(.platform=="linux_deb").id')
     version=$(echo $latest | jq -r '.version')
 
-    if [ "$version" != "${version}" ]
+    if [ "$version" != "${finalAttrs.version}" ]
     then
       # Pre-calculate package hash
       hash=$(nix-prefetch-url --type sha256 $link)
 
       # Update ID and version in source
-      update-source-version ${pname} "$id" --version-key=id
-      update-source-version ${pname} "$version" "$hash" --system=x86_64-linux
+      update-source-version ${finalAttrs.pname} "$id" --version-key=id
+      update-source-version ${finalAttrs.pname} "$version" "$hash" --system=x86_64-linux
     fi
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Unofficial desktop client for F1 TV";
     homepage = "https://multiviewer.app";
     downloadPage = "https://multiviewer.app/download";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ babeuh ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ babeuh ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "multiviewer";
   };
-}
+})
