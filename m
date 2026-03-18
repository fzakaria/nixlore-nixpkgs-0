From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] cups-brother-hll3230cdw: refactor
Date: Wed, 18 Mar 2026 01:21:47 +0000
Message-ID: <500886.patch.6f63aededcaa@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/6f63aededcaa145df89860cf6c029a646b477988
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix b/pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix
index d9dd2af09eb5..f44553180243 100644
--- a/pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix
+++ b/pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix
@@ -4,12 +4,12 @@
   pkgsi686Linux,
 }:
 
-pkgsi686Linux.stdenv.mkDerivation rec {
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "cups-brother-hll3230cdw";
   version = "1.0.2";
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf103925/hll3230cdwpdrv-${version}-0.i386.deb";
-    sha256 = "9d49abc584bf22bc381510618a34107ead6ab14562b51831fefd6009947aa5a9";
+    url = "https://download.brother.com/welcome/dlf103925/hll3230cdwpdrv-${finalAttrs.version}-0.i386.deb";
+    hash = "sha256-nUmrxYS/Irw4FRBhijQQfq1qsUVitRgx/v1gCZR6pak=";
   };
 
   nativeBuildInputs = [
@@ -89,4 +89,4 @@ pkgsi686Linux.stdenv.mkDerivation rec {
     homepage = "http://www.brother.com/";
     downloadPage = "https://support.brother.com/g/b/downloadend.aspx?c=us&lang=en&prod=hll3230cdw_us_eu_as&os=128&dlid=dlf103925_000&flang=4&type3=10283";
   };
-}
+})
