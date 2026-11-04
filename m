From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] qq: fetch signed downloads with fetchurl
Date: Wed, 04 Nov 2026 17:02:08 +0000
Message-ID: <583236.patch.27f76418cb57@nixpkgs.nixlore.dev>
In-Reply-To: <583236@nixpkgs.nixlore.dev>
References: <583236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583236/commits/27f76418cb5726b984f105edc0e8318f6ba2e5ab
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qq/package.nix | 28 +++++++++++-----------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index f40ee730f8e3..72ae343f901e 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
   stdenv,
-  runCommandLocal,
-  curl,
-  cacert,
+  fetchurl,
   jq,
 
   undmg,
@@ -47,26 +45,22 @@ let
 
     fetchqq =
       url: hash:
-      runCommandLocal (baseNameOf url)
-        {
-          outputHash = hash;
-          outputHashMode = "flat";
-          nativeBuildInputs = [
-            curl
-            jq
-            cacert
-          ];
-        }
-        ''
+      fetchurl {
+        inherit url hash;
+        nativeBuildInputs = [ jq ];
+        netrcPhase = ''
+          touch netrc
           # https://github.com/flathub/com.qq.QQ/issues/274#issuecomment-5512982615
           signedUrl=$(
-            curl -fsS --retry 3 -X POST "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign" \
+            curl -fsS --retry 3 --connect-timeout 15 --max-time 60 -X POST "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign" \
               -H "Content-Type: application/json" \
               -H 'x-oidb: {"uint32_command":"0x9b8e","uint32_service_type":1}' \
-              -d "{\"url\":\"${url}\"}" | jq -er '.data.url'
+              --data ${lib.escapeShellArg (lib.toJSON { inherit url; })} \
+              | jq -er '.data.url'
           )
-          curl -fL --retry 3 -o "$out" "$signedUrl"
+          urls=("$signedUrl")
         '';
+      };
 
     # nixpkgs-update: no auto update
     updateScript = ./update.sh;
