From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] steghide: fix repository
Date: Mon, 25 May 2026 08:25:05 +0000
Message-ID: <523922.patch.6a40d27078a4@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/6a40d27078a429e9f28b9d7f69fcdb1a1691638a
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/museoa/steghide
---
 pkgs/by-name/st/steghide/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/steghide/package.nix b/pkgs/by-name/st/steghide/package.nix
index c2cfe781d84e..526924e50749 100644
--- a/pkgs/by-name/st/steghide/package.nix
+++ b/pkgs/by-name/st/steghide/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   autoreconfHook,
   libjpeg,
   libmcrypt,
@@ -13,10 +13,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "steghide";
   version = "0.5.1.1";
 
-  src = fetchFromGitHub {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
     owner = "museoa";
     repo = "steghide";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-uUXEipIUfu9AbG7Ekz+25JkWSEGzqA7sJHZqezLzUto=";
   };
 
@@ -41,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/museoa/steghide";
+    homepage = "https://codeberg.org/museoa/steghide";
     description = "Open source steganography program";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
