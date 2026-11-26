From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zip: enable strictDeps, structuredAttrs, use --replace-fail
Date: Thu, 26 Nov 2026 09:59:06 +0000
Message-ID: <593529.patch.072eeea22dd4@nixpkgs.nixlore.dev>
In-Reply-To: <593529@nixpkgs.nixlore.dev>
References: <593529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593529/commits/072eeea22dd446b41730a63ccdf471ae21070581
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zip/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zip/package.nix b/pkgs/by-name/zi/zip/package.nix
index e67be89c2a9b..9c65cd18245c 100644
--- a/pkgs/by-name/zi/zip/package.nix
+++ b/pkgs/by-name/zi/zip/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace unix/Makefile --replace 'CC = cc' ""
+    substituteInPlace unix/Makefile --replace-fail 'CC = cc' ""
     substituteInPlace unix/configure --replace-fail "O3" "O2"
   '';
 
@@ -102,6 +102,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optional enableNLS libnatspec ++ lib.optional stdenv.hostPlatform.isCygwin libiconv;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Compressor/archiver for creating and modifying zipfiles";
     homepage = "http://www.info-zip.org";
