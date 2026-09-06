From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xmlsec: enable structuredAttrs and strictDeps, remove substituteAllInPlace
Date: Sun, 06 Sep 2026 15:48:17 +0000
Message-ID: <560583.patch.ff03c78b82f0@nixpkgs.nixlore.dev>
In-Reply-To: <560583@nixpkgs.nixlore.dev>
References: <560583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560583/commits/ff03c78b82f03101f1cb38092e08f569b87f98b7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlsec/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
index 9e9e1a4ddd5a..ad0723c6bb8b 100644
--- a/pkgs/by-name/xm/xmlsec/package.nix
+++ b/pkgs/by-name/xm/xmlsec/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xmlsec";
   version = "1.3.7";
 
+  __structuredAttrs = true;
+
   src = fetchurl {
     urls = [
       "https://www.aleksey.com/xmlsec/download/xmlsec1-${finalAttrs.version}.tar.gz"
@@ -39,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteAllInPlace src/dl.c
+    substituteInPlace src/dl.c --replace-fail "@out@" "$out"
   '';
 
   outputs = [
@@ -47,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
