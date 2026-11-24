From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libblake3: add pkgConfigModules/testMetaPkgConfig
Date: Tue, 24 Nov 2026 12:30:22 +0000
Message-ID: <592549.patch.4b6d1de84cfe@nixpkgs.nixlore.dev>
In-Reply-To: <592549@nixpkgs.nixlore.dev>
References: <592549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592549/commits/4b6d1de84cfed56eb467bffbcea424fa60abc723
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblake3/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index 423beceeb7d4..77824086024e 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -4,6 +4,7 @@
   cmake,
   fetchFromGitHub,
   onetbb,
+  testers,
 
   useTBB ? lib.meta.availableOn stdenv.hostPlatform onetbb,
 }:
@@ -39,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -54,5 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
       silvanshade
     ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "libblake3" ];
   };
 })
