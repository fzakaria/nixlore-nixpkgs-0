From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dos2unix: move to the new website
Date: Thu, 12 Nov 2026 13:03:40 +0000
Message-ID: <587189.patch.7f9456881906@nixpkgs.nixlore.dev>
In-Reply-To: <587189@nixpkgs.nixlore.dev>
References: <587189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587189/commits/7f945688190673db7f4d64f3afed68d8251aef1f
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dos2unix/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
index 3472e178df86..b88e184294e4 100644
--- a/pkgs/by-name/do/dos2unix/package.nix
+++ b/pkgs/by-name/do/dos2unix/package.nix
@@ -11,7 +11,10 @@ stdenv.mkDerivation (finalAttrs: {
   version = "7.5.5";
 
   src = fetchurl {
-    url = "https://waterlan.home.xs4all.nl/dos2unix/dos2unix-${finalAttrs.version}.tar.gz";
+    urls = [
+      "https://waterlander.net/dos2unix/files/dos2unix-${finalAttrs.version}.tar.gz"
+      "mirror://sourceforge/project/dos2unix/dos2unix/${finalAttrs.version}/dos2unix-${finalAttrs.version}.tar.gz"
+    ];
     hash = "sha256-dfaSuEhMjCRXmi/9h98WuclCjtlUl+M5OiHRugaXrDM=";
   };
 
@@ -23,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Convert text files with DOS or Mac line breaks to Unix line breaks and vice versa";
-    homepage = "https://waterlan.home.xs4all.nl/dos2unix.html";
+    homepage = "https://waterlander.net/dos2unix/";
     changelog = "https://sourceforge.net/p/dos2unix/dos2unix/ci/dos2unix-${finalAttrs.version}/tree/dos2unix/NEWS.txt?format=raw";
     license = lib.licenses.bsd2;
     maintainers = [ ];
