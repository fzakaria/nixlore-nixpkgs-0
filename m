From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] popt: add pkgConfigModules/testMetaPkgConfig
Date: Tue, 24 Nov 2026 11:44:34 +0000
Message-ID: <592534.patch.1be4b8486316@nixpkgs.nixlore.dev>
In-Reply-To: <592534@nixpkgs.nixlore.dev>
References: <592534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592534/commits/1be4b8486316cd0311d1bc747ba2bfbff291a3ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popt/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
index 1bb32ef40302..b06421f1a281 100644
--- a/pkgs/by-name/po/popt/package.nix
+++ b/pkgs/by-name/po/popt/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch2,
   updateAutotoolsGnuConfigScriptsHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # fails
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -68,5 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
       type = "github";
       spec = "rpm-software-management/popt@popt-${finalAttrs.version}-release";
     };
+    pkgConfigModules = [ "popt" ];
   };
 })
