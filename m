From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popfile: set pname
Date: Sun, 01 Feb 2026 22:19:53 +0000
Message-ID: <486062.patch.0425c6ae207b@nixpkgs.nixlore.dev>
In-Reply-To: <486062@nixpkgs.nixlore.dev>
References: <486062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486062/commits/0425c6ae207b4cb1a08ea39eb370182a4f4dfda7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popfile/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/popfile/package.nix b/pkgs/by-name/po/popfile/package.nix
index e0c7110bc07c..0229b4c79cd9 100644
--- a/pkgs/by-name/po/popfile/package.nix
+++ b/pkgs/by-name/po/popfile/package.nix
@@ -6,13 +6,12 @@
   perlPackages,
 }:
 
-stdenv.mkDerivation rec {
-  appname = "popfile";
+stdenv.mkDerivation (finalAttrs: {
   version = "1.1.3";
-  name = "${appname}-${version}";
+  pname = "popfile";
 
   src = fetchzip {
-    url = "https://getpopfile.org/downloads/${appname}-${version}.zip";
+    url = "https://getpopfile.org/downloads/popfile-${finalAttrs.version}.zip";
     sha256 = "0gcib9j7zxk8r2vb5dbdz836djnyfza36vi8215nxcdfx1xc7l63";
     stripRoot = false;
   };
@@ -65,4 +64,4 @@ stdenv.mkDerivation rec {
     # https://getpopfile.org/docs/faq:systemrequirements
     platforms = lib.platforms.linux;
   };
-}
+})
