From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchtorrent: run hooks when using rqbit
Date: Sat, 09 Aug 2025 19:23:46 +0000
Message-ID: <432330.patch.f63263522188@nixpkgs.nixlore.dev>
In-Reply-To: <432330@nixpkgs.nixlore.dev>
References: <432330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432330/commits/f6326352218852fc9dcb32a9d0c4ca4ab6cd19d9
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postFetch and postUnpack hooks ought to be run in fetchtorrent
regardless of the backend in use.  Ensure that's the case, rather than
only running them if the transmission backend is being used.
---
 pkgs/build-support/fetchtorrent/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
index 91bd35012319..d281e71fe4ae 100644
--- a/pkgs/build-support/fetchtorrent/default.nix
+++ b/pkgs/build-support/fetchtorrent/default.nix
@@ -31,7 +31,7 @@ in
   meta ? { },
 }:
 let
-  afterSuccess = writeShellScript "fetch-bittorrent-done.sh" ''
+  transmissionFinishScript = writeShellScript "fetch-bittorrent-done.sh" ''
     ${postUnpack}
     # Flatten the directory, so that only the torrent contents are in $out, not
     # the folder name
@@ -75,17 +75,26 @@ runCommand name
         mkdir -p $downloadedDirectory
         mkdir -p $HOME/.config/transmission
         cp ${jsonConfig} $HOME/.config/transmission/settings.json
+        port="$(shuf -n 1 -i 49152-65535)"
         function handleChild {
           # This detects failures and logs the contents of the transmission fetch
           find $out
           exit 0
         }
         trap handleChild CHLD
-        transmission-cli --port $(shuf -n 1 -i 49152-65535) --portmap --finish ${afterSuccess} --download-dir $downloadedDirectory --config-dir "$HOME"/.config/transmission "$url"
+        transmission-cli \
+            --port "$port" \
+            --portmap \
+            --finish ${transmissionFinishScript} \
+            --download-dir "$downloadedDirectory" \
+            --config-dir "$HOME"/.config/transmission \
+            "$url"
       ''
     else
       ''
         export HOME=$TMP
         rqbit --disable-dht-persistence --http-api-listen-addr "127.0.0.1:$(shuf -n 1 -i 49152-65535)" download -o $out --exit-on-finish "$url"
+        ${postUnpack}
+        ${postFetch}
       ''
   )
