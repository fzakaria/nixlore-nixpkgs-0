From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqb: enable strictDeps, structuredAttrs, modernize
Date: Wed, 09 Dec 2026 22:50:05 +0000
Message-ID: <600071.patch.e021b8f0fc48@nixpkgs.nixlore.dev>
In-Reply-To: <600071@nixpkgs.nixlore.dev>
References: <600071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600071/commits/e021b8f0fc4825f9267414e1e60d6014308510b9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqb/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libqb/package.nix b/pkgs/by-name/li/libqb/package.nix
index 55ae38254ba1..9f7da4b96f8d 100644
--- a/pkgs/by-name/li/libqb/package.nix
+++ b/pkgs/by-name/li/libqb/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   pkg-config,
   libxml2,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,16 +38,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libxml2 ];
 
+  strictDeps = true;
+
   # Remove configure check for linker flag `--enable-new-dtags`, which fails
   # on darwin. The flag is never used by the Makefile anyway.
   postPatch = ''
     sed -i '/# --enable-new-dtags:/,/esac/ d' configure.ac
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/clusterlabs/libqb";
     description = "Library providing high performance logging, tracing, ipc, and poll";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libqb" ];
   };
 })
