From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mediamtx: add hls.js version consistency test
Date: Sat, 12 Sep 2026 11:16:11 +0000
Message-ID: <562563.patch.2978818541f2@nixpkgs.nixlore.dev>
In-Reply-To: <562563@nixpkgs.nixlore.dev>
References: <562563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562563/commits/2978818541f2528a4a728f443d11491059817a7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediamtx/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mediamtx/package.nix b/pkgs/by-name/me/mediamtx/package.nix
index 59a836d166e6..c450a41c5ef7 100644
--- a/pkgs/by-name/me/mediamtx/package.nix
+++ b/pkgs/by-name/me/mediamtx/package.nix
@@ -4,11 +4,13 @@
   fetchFromGitHub,
   fetchurl,
   nixosTests,
+  runCommand,
 }:
 
 let
+  hlsJsVersion = "1.7.3";
   hlsJs = fetchurl {
-    url = "https://cdn.jsdelivr.net/npm/hls.js@v1.7.3/dist/hls.min.js";
+    url = "https://cdn.jsdelivr.net/npm/hls.js@v${hlsJsVersion}/dist/hls.min.js";
     hash = "sha256-oS5+4c1kpp3NsxQVfkXa/LpwW/sLFEC3k1yyZdN0Qj4=";
   };
 in
@@ -45,6 +47,14 @@ buildGo126Module (finalAttrs: {
 
   passthru.tests = {
     inherit (nixosTests) mediamtx;
+    hlsjs-version = runCommand "mediamtx-hlsjs-version" { } ''
+      expectedVersion=$(cat ${finalAttrs.src}/internal/servers/hls/hlsjsdownloader/VERSION)
+      if [ "$expectedVersion" != "v${hlsJsVersion}" ]; then
+        echo "hls.js version mismatch: upstream requires $expectedVersion, packaged version is v${hlsJsVersion}" >&2
+        exit 1
+      fi
+      touch "$out"
+    '';
   };
 
   meta = {
