From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gwenhywfar: add updateScript
Date: Thu, 07 May 2026 15:13:25 +0000
Message-ID: <517721.patch.031c6cc84771@nixpkgs.nixlore.dev>
In-Reply-To: <517721@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721/commits/031c6cc84771e617c5b97a3a462b9f1037bc6adc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwenhywfar/package.nix | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/gw/gwenhywfar/package.nix b/pkgs/by-name/gw/gwenhywfar/package.nix
index 36bf33875c1a..f43afce3a03f 100644
--- a/pkgs/by-name/gw/gwenhywfar/package.nix
+++ b/pkgs/by-name/gw/gwenhywfar/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   gettext,
   which,
+  writeScript,
 
   # GUI support
   gtk3,
@@ -30,6 +31,33 @@ stdenv.mkDerivation rec {
     hash = "sha256-iRb+qpnLlU+WPyy6jdLf/lfKz38oTa8A6rBxqtb+KrM=";
   };
 
+  passthru = {
+    updateScript = writeScript "update-gwenhywfar" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl gnugrep gnused coreutils common-updater-scripts
+
+      set -eu -o pipefail
+
+      url="https://www.aquamaniac.de/rdm/projects/gwenhywfar/files"
+
+      # Extract all download paths for the tar.gz archives
+      downloads=$(curl -s "$url" | grep -Po 'attachments/download/\d+/gwenhywfar-\d+\.\d+\.\d+\.tar\.gz')
+
+      # Use version sort (-V) to find the highest version number
+      latest_version=$(echo "$downloads" | grep -Po '\d+\.\d+\.\d+' | sort -V | tail -n 1)
+
+      # Grab the exact download path for that specific highest version
+      latest_download=$(echo "$downloads" | grep "gwenhywfar-$latest_version\.tar\.gz" | head -n 1)
+      latest_release_id=$(echo "$latest_download" | cut -d'/' -f3)
+
+      # Update the releaseId statically inside this nix file
+      sed -i "s/releaseId = \"[0-9]\+\";/releaseId = \"$latest_release_id\";/" pkgs/by-name/gw/gwenhywfar/package.nix
+
+      # Update the version and hash using the standard Nixpkgs tool
+      update-source-version gwenhywfar "$latest_version"
+    '';
+  };
+
   configureFlags = [
     "--with-openssl-includes=${openssl.dev}/include"
     "--with-openssl-libs=${lib.getLib openssl}/lib"
