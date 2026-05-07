From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libchipcard: add updateScript
Date: Thu, 07 May 2026 15:13:27 +0000
Message-ID: <517721.patch.c22ba4b3c3ac@nixpkgs.nixlore.dev>
In-Reply-To: <517721@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721/commits/c22ba4b3c3ac9328414aa4c57cb33bb21bd037b9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchipcard/package.nix | 28 +++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/li/libchipcard/package.nix b/pkgs/by-name/li/libchipcard/package.nix
index b934f4c67f14..c4e8be2647ab 100644
--- a/pkgs/by-name/li/libchipcard/package.nix
+++ b/pkgs/by-name/li/libchipcard/package.nix
@@ -6,6 +6,7 @@
   gwenhywfar,
   pcsclite,
   zlib,
+  writeScript,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,6 +19,33 @@ stdenv.mkDerivation rec {
     hash = "sha256-bAf1J0F/dWIHT5kBLaTRHrTbr9M/SeZrRCzNbjuM/SA=";
   };
 
+  passthru = {
+    updateScript = writeScript "update-libchipcard" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl gnugrep gnused coreutils common-updater-scripts
+
+      set -eu -o pipefail
+
+      url="https://www.aquamaniac.de/rdm/projects/libchipcard/files"
+
+      # Extract all download paths for the tar.gz archives
+      downloads=$(curl -s "$url" | grep -Po 'attachments/download/\d+/libchipcard-\d+\.\d+\.\d+\.tar\.gz')
+
+      # Use version sort (-V) to find the highest version number
+      latest_version=$(echo "$downloads" | grep -Po '\d+\.\d+\.\d+' | sort -V | tail -n 1)
+
+      # Grab the exact download path for that specific highest version
+      latest_download=$(echo "$downloads" | grep "libchipcard-$latest_version\.tar\.gz" | head -n 1)
+      latest_release_id=$(echo "$latest_download" | cut -d'/' -f3)
+
+      # Update the releaseId statically inside this nix file
+      sed -i "s/releaseId = \"[0-9]\+\";/releaseId = \"$latest_release_id\";/" pkgs/by-name/li/libchipcard/package.nix
+
+      # Update the version and hash using the standard Nixpkgs tool
+      update-source-version libchipcard "$latest_version"
+    '';
+  };
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
