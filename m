From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nginxModules.vod: 1.7.0 -> 1.9.1
Date: Sat, 25 Jul 2026 19:19:06 +0000
Message-ID: <545717.patch.1af39c19caef@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/1af39c19caef126436c5c89466c79c8b53cd5955
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dio-az/nginx-vod-module/releases/tag/v1.7.1
https://github.com/dio-az/nginx-vod-module/releases/tag/v1.7.2
https://github.com/dio-az/nginx-vod-module/releases/tag/v1.7.3
https://github.com/dio-az/nginx-vod-module/releases/tag/v1.7.4
https://github.com/dio-az/nginx-vod-module/releases/tag/v1.8.0
https://github.com/dio-az/nginx-vod-module/releases/tag/v1.8.1
https://github.com/dio-az/nginx-vod-module/releases/tag/v1.9.0
https://github.com/dio-az/nginx-vod-module/releases/tag/v1.9.1
---
 pkgs/servers/http/nginx/modules/vod/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/vod/package.nix b/pkgs/servers/http/nginx/modules/vod/package.nix
index a0e19c525fd0..29ac8fdf85c3 100644
--- a/pkgs/servers/http/nginx/modules/vod/package.nix
+++ b/pkgs/servers/http/nginx/modules/vod/package.nix
@@ -12,13 +12,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "vod";
-  version = "1.7.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "dio-az";
     repo = "nginx-vod-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IcXbbmAs16F9qOEJWgH6XqP5sBMYszclGByVghj0eBM=";
+    hash = "sha256-18LA3Thiz4EnVkRp6j5BuTyIcd0zXgyyvW6yuzm7vRs=";
   };
 
   postPatch = ''
@@ -34,9 +34,10 @@ mkNginxPlugin (finalAttrs: {
     libiconv
   ];
 
-  passthru.tests = nixosTests.frigate;
+  passthru.tests = { inherit (nixosTests) frigate; };
 
   meta = {
+    changelog = "https://github.com/dio-az/nginx-vod-module/releases/tag/${finalAttrs.src.tag}";
     description = "VOD packager";
     homepage = "https://github.com/dio-az/nginx-vod-module";
     license = lib.licenses.agpl3Only;
