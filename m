From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] aqbanking: add updateScript
Date: Thu, 07 May 2026 15:13:29 +0000
Message-ID: <517721.patch.7eed9ff15da6@nixpkgs.nixlore.dev>
In-Reply-To: <517721@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721/commits/7eed9ff15da6984bec8a72ddc5e28db64ff54635
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aqbanking/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/aq/aqbanking/package.nix b/pkgs/by-name/aq/aqbanking/package.nix
index 0c1c37f978df..d0d01651c6bc 100644
--- a/pkgs/by-name/aq/aqbanking/package.nix
+++ b/pkgs/by-name/aq/aqbanking/package.nix
@@ -11,6 +11,7 @@
   gettext,
   xmlsec,
   zlib,
+  writeScript,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,33 @@ stdenv.mkDerivation rec {
     hash = "sha256-/JSivr+7T8JrmNyTyPo2qAJimM15lfeYIcSA2zVYf2s=";
   };
 
+  passthru = {
+    updateScript = writeScript "update-aqbanking" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl gnugrep gnused coreutils common-updater-scripts
+
+      set -eu -o pipefail
+
+      url="https://www.aquamaniac.de/rdm/projects/aqbanking/files"
+
+      # Extract all download paths for the tar.gz archives
+      downloads=$(curl -s "$url" | grep -Po 'attachments/download/\d+/aqbanking-\d+\.\d+\.\d+\.tar\.gz')
+
+      # Use version sort (-V) to find the highest version number
+      latest_version=$(echo "$downloads" | grep -Po '\d+\.\d+\.\d+' | sort -V | tail -n 1)
+
+      # Grab the exact download path for that specific highest version
+      latest_download=$(echo "$downloads" | grep -F "aqbanking-$latest_version.tar.gz" | head -n 1)
+      latest_release_id=$(echo "$latest_download" | cut -d/ -f3)
+
+      # Update the releaseId statically inside this nix file
+      sed -i "s/releaseId = \"[0-9]\+\";/releaseId = \"$latest_release_id\";/" pkgs/by-name/aq/aqbanking/package.nix
+
+      # Update the version and hash using the standard Nixpkgs tool
+      update-source-version aqbanking "$latest_version"
+    '';
+  };
+
   # Set the include dir explicitly, this fixes a build error when building
   # kmymoney because otherwise the includedir is overwritten by gwenhywfar's
   # cmake file
