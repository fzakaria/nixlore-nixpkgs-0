From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovftool: fix fetching
Date: Sat, 21 Mar 2026 22:42:52 +0000
Message-ID: <502051.patch.cf378a9bc842@nixpkgs.nixlore.dev>
In-Reply-To: <502051@nixpkgs.nixlore.dev>
References: <502051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502051/commits/cf378a9bc842a07fc22370c8d67a6fc04d5570d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent changes to fetchurl break what we were doing. Write our own
fetcher.

(cherry picked from commit 39e45782b594d62e8fdb0f5343156bea3f68583d)
---
 pkgs/by-name/ov/ovftool/package.nix | 54 ++++++++++++++++++++---------
 1 file changed, 38 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ov/ovftool/package.nix b/pkgs/by-name/ov/ovftool/package.nix
index fe4888375a97..dde5696aaffd 100644
--- a/pkgs/by-name/ov/ovftool/package.nix
+++ b/pkgs/by-name/ov/ovftool/package.nix
@@ -1,6 +1,7 @@
 {
   autoPatchelfHook,
   c-ares,
+  cacert,
   curl,
   darwin,
   expat,
@@ -17,6 +18,7 @@
   openssl,
   stdenv,
   unzip,
+  writeShellScript,
   xercesc,
   zlib,
   acceptBroadcomEula ? false,
@@ -48,27 +50,47 @@ let
           ;
       };
     in
-    fetchurl {
+    stdenv.mkDerivation {
       name = fileName;
       url =
         (mkBaseUrl toolId)
         + "?p_p_id=SDK_AND_TOOL_DETAILS_INSTANCE_iwlk&p_p_lifecycle=2&p_p_resource_id=documentDownloadArtifact";
-      curlOptsList = [
-        "--json"
-        requestJson
-      ];
-      downloadToTemp = true;
-      nativeBuildInputs = [ jq ];
-      postFetch = ''
-        # Try again with the new URL
-        urls="$(jq -r 'if (.success == true) then .data.downloadUrl else error(. | tostring) end' < "$downloadedFile" || exit $?)" \
-          downloadToTemp="" \
-          curlOptsList="" \
-          curlOpts="" \
-          postFetch="" \
-          exec "$SHELL" "''${BASH_ARGV[@]}"
+      builder = writeShellScript "builder.sh" ''
+        curlVersion=$(${curl}/bin/curl -V | head -1 | cut -d' ' -f2)
+
+        curl=(
+          ${lib.getExe curl}
+          --location
+          --retry 3
+          --user-agent "curl/$curlVersion Nixpkgs/${lib.trivial.release}"
+          --cacert ${cacert}/etc/ssl/certs/ca-bundle.crt
+          $NIX_CURL_FLAGS
+        )
+
+        "''${curl[@]}" --json ${lib.escapeShellArg requestJson} --output details.json "$url"
+
+        echo "Details: $(<details.json)" >&2
+        url="$(jq -r 'if (.success == true) then .data.downloadUrl else error(. | tostring) end' < details.json || exit 1)"
+
+        echo "Redirect URL: $url" >&2
+        if [ -n "$url" ]; then
+          "''${curl[@]}" --output "$out" "$url"
+        else
+          echo "Couldn't get redirect URL, exiting." >&2
+          exit 1
+        fi
       '';
-      inherit hash;
+      nativeBuildInputs = [
+        curl
+        jq
+      ];
+      outputHashAlgo = "sha256";
+      outputHash = hash;
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        # This variable allows the user to pass additional options to curl
+        "NIX_CURL_FLAGS"
+      ];
     };
 
   ovftoolSystems = {
