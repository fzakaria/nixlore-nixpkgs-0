From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/55] super-productivity: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:16 +0000
Message-ID: <582104.patch.1b0fa3c64d57@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/1b0fa3c64d5706b7ab226bf65adbf7541530e14b
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super-productivity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 4b9b34ae9c9c..43c93a651fcd 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -42,6 +42,7 @@ buildNpmPackage (finalAttrs: {
       inherit (finalAttrs) version src;
 
       nativeBuildInputs = [
+        cacert
         prefetch-npm-deps
         rsync
       ];
@@ -55,7 +56,6 @@ buildNpmPackage (finalAttrs: {
         # this flag.
         FORCE_EMPTY_CACHE = true;
         NPM_FETCHER_VERSION = "2";
-        SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
       };
 
       buildPhase = ''
