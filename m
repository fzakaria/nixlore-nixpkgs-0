From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] srtp: add pkgConfigModules/hasPkgConfigModules
Date: Tue, 01 Dec 2026 11:52:01 +0000
Message-ID: <596073.patch.55cbfee53fd0@nixpkgs.nixlore.dev>
In-Reply-To: <596073@nixpkgs.nixlore.dev>
References: <596073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596073/commits/55cbfee53fd0cfd90397139457b92b40a1f7fe6f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srtp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sr/srtp/package.nix b/pkgs/by-name/sr/srtp/package.nix
index 9e04b21ebcfa..af35dd735ac6 100644
--- a/pkgs/by-name/sr/srtp/package.nix
+++ b/pkgs/by-name/sr/srtp/package.nix
@@ -7,6 +7,7 @@
   ninja,
   openssl,
   pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -61,5 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ r-burns ];
+    pkgConfigModules = [ "libsrtp2" ];
   };
 })
