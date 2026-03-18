From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] mfcj470dwlpr: refactor, fix pname
Date: Wed, 18 Mar 2026 01:21:48 +0000
Message-ID: <500886.patch.9987b23e14f5@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/9987b23e14f5b01848a2048424b70ef9ccb3b1cb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mf/mfcj470dwlpr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mf/mfcj470dwlpr/package.nix b/pkgs/by-name/mf/mfcj470dwlpr/package.nix
index eca0f92ee829..dde706809f01 100644
--- a/pkgs/by-name/mf/mfcj470dwlpr/package.nix
+++ b/pkgs/by-name/mf/mfcj470dwlpr/package.nix
@@ -5,13 +5,13 @@
   pkgsi686Linux,
 }:
 
-pkgsi686Linux.stdenv.mkDerivation rec {
-  pname = "mfcj470dw-cupswrapper";
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "mfcj470dwlpr";
   version = "3.0.0-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf006843/mfcj470dwlpr-${version}.i386.deb";
-    sha256 = "7202dd895d38d50bb767080f2995ed350eed99bc2b7871452c3c915c8eefc30a";
+    url = "https://download.brother.com/welcome/dlf006843/mfcj470dwlpr-${finalAttrs.version}.i386.deb";
+    hash = "sha256-cgLdiV041Qu3ZwgPKZXtNQ7tmbwreHFFLDyRXI7vwwo=";
   };
 
   nativeBuildInputs = [ pkgsi686Linux.makeWrapper ];
@@ -67,4 +67,4 @@ pkgsi686Linux.stdenv.mkDerivation rec {
     downloadPage = "http://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj470dw_us_eu_as&os=128";
     maintainers = [ lib.maintainers.yochai ];
   };
-}
+})
