From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lrdf: add pkgConfigModules/testMetaPkgConfig
Date: Fri, 04 Dec 2026 17:38:00 +0000
Message-ID: <597584.patch.091ce8772365@nixpkgs.nixlore.dev>
In-Reply-To: <597584@nixpkgs.nixlore.dev>
References: <597584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597584/commits/091ce87723659a043e099e5d7f57f8b229e0ac23
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lrdf/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lr/lrdf/package.nix b/pkgs/by-name/lr/lrdf/package.nix
index 35797d3e171e..f4b0ebb82507 100644
--- a/pkgs/by-name/lr/lrdf/package.nix
+++ b/pkgs/by-name/lr/lrdf/package.nix
@@ -8,6 +8,7 @@
   librdf_raptor2,
   doCheck ? config.doCheckByDefault or false,
   ladspaPlugins,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -46,5 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "lrdf" ];
   };
 })
