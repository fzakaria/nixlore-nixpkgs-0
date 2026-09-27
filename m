From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.brotli: 1.0.0rc-unstable-2022-04-29 -> 1.0.0rc-unstable-2023-10-09, build dynamic
Date: Sun, 27 Sep 2026 21:41:11 +0000
Message-ID: <567664.patch.98abcbc65f1a@nixpkgs.nixlore.dev>
In-Reply-To: <567664@nixpkgs.nixlore.dev>
References: <567664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567664/commits/98abcbc65f1a409d0b019862dfb5075e038f5d55
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/brotli/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/brotli/package.nix b/pkgs/servers/http/nginx/modules/brotli/package.nix
index 1b2747af8207..822f5232cbd6 100644
--- a/pkgs/servers/http/nginx/modules/brotli/package.nix
+++ b/pkgs/servers/http/nginx/modules/brotli/package.nix
@@ -7,13 +7,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "brotli";
-  version = "1.0.0rc-unstable-2022-04-29";
+  version = "1.0.0rc-unstable-2023-10-09";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "ngx_brotli";
-    rev = "6e975bcb015f62e1f303054897783355e2a877dc";
-    hash = "sha256-G0IDYlvaQzzJ6cNTSGbfuOuSXFp3RsEwIJLGapTbDgo=";
+    rev = "a71f9312c2deb28875acc7bacfdd5695a111aa53";
+    hash = "sha256-5XSEqXyaIKoUzs1OC6WGPwqpx8JWaE0aMlfjvOoYs3U=";
   };
 
   postPatch = ''
@@ -23,6 +23,10 @@ mkNginxPlugin (finalAttrs: {
 
   buildInputs = [ brotli ];
 
+  passthru = {
+    dynamic = true;
+  };
+
   meta = {
     description = "Brotli compression";
     homepage = "https://github.com/google/ngx_brotli";
