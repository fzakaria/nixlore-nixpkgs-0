From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mailcap: enable structuredAttrs, use --replace-fail
Date: Wed, 12 Aug 2026 18:25:57 +0000
Message-ID: <551993.patch.b0e4460ffe72@nixpkgs.nixlore.dev>
In-Reply-To: <551993@nixpkgs.nixlore.dev>
References: <551993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551993/commits/b0e4460ffe72e2830782c2c9cbdac7cb703cdbc2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailcap/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
index 94437fb41acc..96428bde7317 100644
--- a/pkgs/by-name/ma/mailcap/package.nix
+++ b/pkgs/by-name/ma/mailcap/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    substituteInPlace mailcap --replace "/usr/bin/" ""
+    substituteInPlace mailcap --replace-fail "/usr/bin/" ""
     sh generate-nginx-mimetypes.sh < mime.types > nginx-mime.types
 
     install -D -m0644 nginx-mime.types $out/etc/nginx/mime.types
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.nginx-mime = nixosTests.nginx-mime;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Helper application and MIME type associations for file types";
     homepage = "https://pagure.io/mailcap";
