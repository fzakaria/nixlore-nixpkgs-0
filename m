From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tamsyn: modernize, fix src, remove homepage and downloadPage
Date: Sat, 07 Nov 2026 00:41:24 +0000
Message-ID: <584217.patch.6df9436bfdef@nixpkgs.nixlore.dev>
In-Reply-To: <584217@nixpkgs.nixlore.dev>
References: <584217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584217/commits/6df9436bfdef6f2f7786bbc99af78f887331dddc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f173a1e9de11a899b52542c9b6d8592f8e21c714)
---
 pkgs/by-name/ta/tamsyn/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/tamsyn/package.nix b/pkgs/by-name/ta/tamsyn/package.nix
index a857176ee1a8..444fb5e626ec 100644
--- a/pkgs/by-name/ta/tamsyn/package.nix
+++ b/pkgs/by-name/ta/tamsyn/package.nix
@@ -6,16 +6,13 @@
   mkfontscale,
 }:
 
-let
-  version = "1.11";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tamsyn-font";
-  inherit version;
+  version = "1.11";
 
   src = fetchurl {
-    url = "http://www.fial.com/~scott/tamsyn-font/download/tamsyn-font-${version}.tar.gz";
-    sha256 = "0kpjzdj8sv5871b8827mjgj9dswk75h94jj5iia2bds18ih1pglp";
+    url = "https://web.archive.org/web/20250824075220if_/http://www.fial.com/~scott/tamsyn-font/download/tamsyn-font-${finalAttrs.version}.tar.gz";
+    hash = "sha256-l74bYERBtyVUjEVKkmA5k+uW5JP1CIRWOKhsjWT78k4=";
   };
 
   nativeBuildInputs = [
@@ -52,9 +49,7 @@ stdenv.mkDerivation {
       font was further inspired by Gohufont, Terminus, Dina, Proggy, Fixedsys, and
       Consolas.
     '';
-    homepage = "http://www.fial.com/~scott/tamsyn-font/";
-    downloadPage = "http://www.fial.com/~scott/tamsyn-font/download";
     license = lib.licenses.free;
     maintainers = [ lib.maintainers.rps ];
   };
-}
+})
