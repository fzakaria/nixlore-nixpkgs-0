From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] audiobookshelf: replace wrapper script with makeWrapper
Date: Sun, 18 Oct 2026 23:16:41 +0000
Message-ID: <575784.patch.e068e3c38bd9@nixpkgs.nixlore.dev>
In-Reply-To: <575784@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784/commits/e068e3c38bd9a77c4041afd6116f1da4136426d5
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 49 +++++++++-------
 pkgs/by-name/au/audiobookshelf/wrapper.nix | 68 ----------------------
 2 files changed, 29 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/au/audiobookshelf/wrapper.nix

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 0a43e5266c72..858c5514b0ab 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildNpmPackage,
   callPackage,
@@ -10,23 +9,13 @@
   util-linux,
   python3,
   typescript_5,
-  getopt,
+  jq,
   nixosTests,
   nix-update-script,
 }:
 
 let
-  ffmpeg-full = ffmpeg_8-full;
   nodejs = nodejs_24;
-
-  wrapper = import ./wrapper.nix {
-    inherit
-      stdenv
-      ffmpeg-full
-      nunicode
-      getopt
-      ;
-  };
 in
 buildNpmPackage (finalAttrs: {
   pname = "audiobookshelf";
@@ -47,24 +36,44 @@ buildNpmPackage (finalAttrs: {
   nativeBuildInputs = [
     python3
     typescript_5
+    jq
   ];
 
   npmBuildScript = "build:server";
   npmInstallFlags = [ "--omit=dev" ];
 
+  makeWrapperArgs = [
+    "--set"
+    "FFMPEG_PATH"
+    (lib.getExe ffmpeg_8-full)
+    "--set"
+    "FFPROBE_PATH"
+    (lib.getExe' ffmpeg_8-full "ffprobe")
+    "--set"
+    "NODE_ENV"
+    "production"
+    "--set"
+    "NUSQLITE3_PATH"
+    "${nunicode.sqlite}/lib/libnusqlite3"
+    "--set"
+    "SKIP_BINARIES_CHECK"
+    "1"
+    "--set"
+    "SOURCE"
+    "nixpkgs"
+  ];
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/opt/{client,dist-server}
-    cp -r dist-server/{index.js,package.json,server} $out/opt/dist-server/
-    cp -r node_modules package.json $out/opt/
-    cp -r ${finalAttrs.passthru.client} $out/opt/client/dist
-    mkdir $out/bin
+    packageOut="$out/lib/node_modules/$(jq --raw-output '.name' package.json)"
 
-    echo '${wrapper}' > $out/bin/audiobookshelf
-    echo "  exec ${finalAttrs.nodejs}/bin/node $out/opt/dist-server/index.js" >> $out/bin/audiobookshelf
+    mkdir -p "$packageOut"/{client,dist-server}
+    cp -r dist-server/{index.js,package.json,server} "$packageOut"/dist-server/
+    cp -r node_modules package.json "$packageOut"/
+    cp -r ${finalAttrs.passthru.client} "$packageOut"/client/dist
 
-    chmod +x $out/bin/audiobookshelf
+    nodejsInstallExecutables
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/au/audiobookshelf/wrapper.nix b/pkgs/by-name/au/audiobookshelf/wrapper.nix
deleted file mode 100644
index 32d2705b6c62..000000000000
--- a/pkgs/by-name/au/audiobookshelf/wrapper.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  ffmpeg-full,
-  nunicode,
-  getopt,
-}:
-''
-  #!${stdenv.shell}
-
-  port=8000
-  host=0.0.0.0
-  config=$(pwd)/config
-  metadata=$(pwd)/metadata
-
-  LONGOPTS=host:,port:,config:,metadata:,help
-  args=$(${getopt}/bin/getopt -l "$LONGOPTS" -o h -- "$@")
-
-  eval set -- "$args"
-
-  while [ $# -ge 1 ]; do
-    case "$1" in
-      --)
-        # No more options left.
-        shift
-        break
-        ;;
-      --host)
-        host="$2"
-        shift
-        ;;
-      --port)
-        port="$2"
-        shift
-        ;;
-      --config)
-        if [[ "''${2:0:1}" = "/" ]]; then
-          config="$2"
-        else
-          config="$(pwd)/$2"
-        fi
-        shift
-        ;;
-      --metadata)
-        if [[ "''${2:0:1}" = "/" ]]; then
-          metadata="$2"
-        else
-          metadata="$(pwd)/$2"
-        fi
-        shift
-        ;;
-      --help|-h)
-        echo "Usage: audiobookshelf [--host <host>] [--port <port>] [--metadata <dir>] [--config <dir>]"
-        exit 0
-        ;;
-    esac
-    shift
-  done
-
-  NODE_ENV=production \
-    SOURCE=nixpkgs \
-    SKIP_BINARIES_CHECK=1 \
-    FFMPEG_PATH=${ffmpeg-full}/bin/ffmpeg \
-    FFPROBE_PATH=${ffmpeg-full}/bin/ffprobe \
-    NUSQLITE3_PATH=${nunicode.sqlite}/lib/libnusqlite3 \
-    CONFIG_PATH="$config" \
-    METADATA_PATH="$metadata" \
-    PORT="$port" \
-    HOST="$host" \''
