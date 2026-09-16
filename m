From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] roon-server: 2.70.1671 -> 2.71.1683
Date: Wed, 16 Sep 2026 23:00:11 +0000
Message-ID: <564045.patch.c2bb4505e50d@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/c2bb4505e50d8a4d5b0e921bc4b5d6d7564a87da
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.roonlabs.com/t/roon-2-71-hotfix-1683-is-live/323450

Assisted-by: Pi (OpenAI Codex gpt-5.6-sol)
---
 pkgs/by-name/ro/roon-server/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index 7c92324111f7..5eef70809318 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -16,7 +16,7 @@
   stdenv,
 }:
 let
-  version = "2.70.1671";
+  version = "2.71.1683";
   urlVersion = builtins.replaceStrings [ "." ] [ "0" ] version;
 in
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-vYFhYMGFyu/eaQnVoRij9aUP9aZvxBj8N7yHmXD7904=";
+    hash = "sha256-z/8rORTsDUhgh2hfep62jMVeAvX/c5HW4vBkVnvhcQc=";
   };
 
   dontConfigure = true;
@@ -50,19 +50,14 @@ stdenv.mkDerivation {
       # NB: While this might seem like odd behavior, it's what Roon expects. The
       # tarball distribution provides scripts that do a bunch of nonsense on top
       # of what wrapBin is doing here, so consider it the lesser of two evils.
-      # I didn't bother checking whether the symlinks are really necessary, but
-      # I wouldn't put it past Roon to have custom code based on the binary
-      # name, so we're playing it safe.
       wrapBin = binPath: ''
         (
           binDir="$(dirname "${binPath}")"
           binName="$(basename "${binPath}")"
-          dotnetDir="$out/RoonDotnet"
+          actualBin="$binDir/$binName.exe"
 
-          ln -sf "$dotnetDir/dotnet" "$dotnetDir/$binName"
           rm "${binPath}"
-          makeWrapper "$dotnetDir/$binName" "${binPath}" \
-            --add-flags "$binDir/$binName.dll" \
+          makeWrapper "$actualBin" "${binPath}" \
             --argv0 "$binName" \
             --prefix LD_LIBRARY_PATH : "${
               lib.makeLibraryPath [
@@ -72,7 +67,7 @@ stdenv.mkDerivation {
                 openssl
               ]
             }" \
-            --prefix PATH : "$dotnetDir" \
+            --prefix PATH : "$binDir" \
             --prefix PATH : "${
               lib.makeBinPath [
                 alsa-utils
@@ -80,8 +75,7 @@ stdenv.mkDerivation {
                 ffmpeg
               ]
             }" \
-            --chdir "$binDir" \
-            --set DOTNET_ROOT "$dotnetDir"
+            --chdir "$binDir"
         )
       '';
     in
