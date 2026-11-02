From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/55] kingfisher: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:52 +0000
Message-ID: <582104.patch.bf9e0017a362@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/bf9e0017a36258f78b96d530aa208eccffd83399
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kingfisher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kingfisher/package.nix b/pkgs/by-name/ki/kingfisher/package.nix
index d72c23a7c5e4..a30d393d3f65 100644
--- a/pkgs/by-name/ki/kingfisher/package.nix
+++ b/pkgs/by-name/ki/kingfisher/package.nix
@@ -32,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    cacert
   ];
 
   buildInputs = [
@@ -45,7 +46,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
-    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
     VECTORSCAN_BUILD_FROM_SOURCE = "1";
   };
 
