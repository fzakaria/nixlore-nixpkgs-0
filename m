From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fetchtorrent: handle single-file downloads
Date: Sat, 07 Mar 2026 00:10:59 +0000
Message-ID: <497402.patch.2e3d501f48e2@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402/commits/2e3d501f48e2a882f8f6d44868ecdb1898075d07
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we'd attempt to flatten all downloads with:

    mv -v $downloadedDir/*/* $out

However, this doesn't work when we download a single file to
`$downloadedDir/some-file-name`.

This patch handles this case as follows:

1. If no files were downloaded, we exit with an error.

2. If a single directory was downloaded, we flatten it.

3. If a single file was downloaded we move it to $out.

4. If multiple files/directories were downloaded directly to
`$downloadedDir`, we move all these files into $out directly. I haven't
encountered this last case, but it doesn't add any complexity to support
it.
---
 pkgs/build-support/fetchtorrent/default.nix | 76 +++++++++++----------
 1 file changed, 40 insertions(+), 36 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
index 4dc41b0edcd8..36ace6b9e2a8 100644
--- a/pkgs/build-support/fetchtorrent/default.nix
+++ b/pkgs/build-support/fetchtorrent/default.nix
@@ -31,15 +31,45 @@ let
   # Default to flattening if no flatten argument was specified.
   flatten' = if flatten == null then true else flatten;
 
-  transmissionFinishScript = writeShellScript "fetch-bittorrent-done.sh" ''
+  setupScript = ''
+    export HOME=$TMP
+    mkdir -p $out
+    downloadedDirectory=${
+      if flatten' then "$(mktemp -d $out/downloadedDirectory.XXXXXXXXXX)" else "$out"
+    }
+    export downloadedDirectory # See https://www.shellcheck.net/wiki/SC2155
+    port="$(shuf -n 1 -i 49152-65535)"
+  '';
+
+  flattenScript = ''
+    (
+      shopt -s dotglob nullglob
+      downloadedFiles=($downloadedDirectory/*)
+      if [[ ''${#downloadedFiles[@]} -eq 0 ]]; then
+        echo "Failed to download any files."
+        exit 1
+      elif [[ ''${#downloadedFiles[@]} -eq 1 ]] && [[ -d "$downloadedFiles" ]]; then
+        # Flatten the directory, so that only the torrent contents are in $out,
+        # not the folder name
+        mv -v "$downloadedFiles"/* $out
+      else
+        # Either we downloaded a single (regular) file, or we downloaded
+        # multiple files/directories. We can't flatten, so we move them to
+        # $out.
+        mv -v "''${downloadedFiles[@]}" $out
+      fi
+      rm -v -rf $downloadedDirectory
+    )
+  '';
+
+  finishScript = ''
     ${postUnpack}
-    # Flatten the directory, so that only the torrent contents are in $out, not
-    # the folder name
-    shopt -s dotglob
-    mv -v $downloadedDirectory/*/* $out
-    rm -v -rf $downloadedDirectory
-    unset downloadedDirectory
+    ${lib.optionalString flatten' flattenScript}
     ${postFetch}
+  '';
+
+  transmissionFinishScript = writeShellScript "fetch-bittorrent-done.sh" ''
+    ${finishScript}
     kill $PPID
   '';
   jsonConfig = (formats.json { }).generate "jsonConfig" config;
@@ -115,12 +145,9 @@ runCommand name
   (
     if (backend == "transmission") then
       ''
-        export HOME=$TMP
-        mkdir -p $out
-        export downloadedDirectory=$(mktemp -d $out/downloadedDirectory.XXXXXXXXXX)
+        ${setupScript}
         mkdir -p $HOME/.config/transmission
         cp ${jsonConfig} $HOME/.config/transmission/settings.json
-        port="$(shuf -n 1 -i 49152-65535)"
         function handleChild {
           # This detects failures and logs the contents of the transmission fetch
           find $out
@@ -136,18 +163,7 @@ runCommand name
       ''
     else
       ''
-        export HOME=$TMP
-      ''
-      + lib.optionalString flatten' ''
-        mkdir -p $out
-        downloadedDirectory=$(mktemp -d $out/downloadedDirectory.XXXXXXXXXX)
-      ''
-      + lib.optionalString (!flatten') ''
-        downloadedDirectory=$out
-      ''
-      + ''
-        port="$(shuf -n 1 -i 49152-65535)"
-
+        ${setupScript}
         rqbit \
             --disable-dht-persistence \
             --http-api-listen-addr "127.0.0.1:$port" \
@@ -155,18 +171,6 @@ runCommand name
             -o "$downloadedDirectory" \
             --exit-on-finish \
             "$url"
-
-        ${postUnpack}
-      ''
-      + lib.optionalString flatten' ''
-        # Flatten the directory, so that only the torrent contents are in $out,
-        # not the folder name
-        shopt -s dotglob
-        mv -v $downloadedDirectory/*/* $out
-        rm -v -rf $downloadedDirectory
-        unset downloadedDirectory
-      ''
-      + ''
-        ${postFetch}
+        ${finishScript}
       ''
   )
