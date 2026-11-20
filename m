From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dav1d: add pkgConfigModules and testMetaPkgConfig
Date: Fri, 20 Nov 2026 17:27:03 +0000
Message-ID: <590932.patch.54d24d50eda6@nixpkgs.nixlore.dev>
In-Reply-To: <590932@nixpkgs.nixlore.dev>
References: <590932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590932/commits/54d24d50eda64fb56bbb6737e559ad89883ab1ee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dav1d/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/da/dav1d/package.nix b/pkgs/by-name/da/dav1d/package.nix
index 446fd503c502..fe55ef184b43 100644
--- a/pkgs/by-name/da/dav1d/package.nix
+++ b/pkgs/by-name/da/dav1d/package.nix
@@ -21,6 +21,7 @@
   handbrake,
   libavif,
   libheif,
+  testers,
 }:
 
 assert useVulkan -> withExamples;
@@ -75,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       libavif
       libheif
       ;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -93,5 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = [ ];
+    pkgConfigModules = [ "dav1d" ];
   };
 })
