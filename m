From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apr: add pkgConfigModules/testMetaPkgConfig
Date: Mon, 23 Nov 2026 13:56:59 +0000
Message-ID: <592135.patch.4fc1f1e12293@nixpkgs.nixlore.dev>
In-Reply-To: <592135@nixpkgs.nixlore.dev>
References: <592135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592135/commits/4fc1f1e1229362f465ca6b3f6c10b7fca5a19db2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apr/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ap/apr/package.nix b/pkgs/by-name/ap/apr/package.nix
index b3be49211adc..049235c8981e 100644
--- a/pkgs/by-name/ap/apr/package.nix
+++ b/pkgs/by-name/ap/apr/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   buildPackages,
   autoreconfHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -74,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -83,5 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     license = lib.licenses.asl20;
     maintainers = [ ];
+    pkgConfigModules = [ "apr-1" ];
   };
 })
