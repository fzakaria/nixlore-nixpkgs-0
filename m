From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] openrct2: add innoextract to wrapper PATH
Date: Thu, 05 Nov 2026 19:45:16 +0000
Message-ID: <583759.patch.e7f986ce5e89@nixpkgs.nixlore.dev>
In-Reply-To: <583759@nixpkgs.nixlore.dev>
References: <583759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583759/commits/e7f986ce5e8914dc2db5c878c1c6127f3b45acaa
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 29a5fb3bd28c..e1d0b54da836 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -98,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     gbenchmark
     icu
-    innoextract
     jansson
     libGLU
     libiconv
@@ -206,6 +205,7 @@ stdenv.mkDerivation (finalAttrs: {
     else
       ''
         wrapProgram $out/bin/openrct2 \
+          --suffix PATH : ${lib.makeBinPath [ innoextract ]} \
           ${
             lib.optionalString (
               rct1Path != null
