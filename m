From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] hwloc: add pkgConfigModules/testMetaPkgConfig
Date: Tue, 24 Nov 2026 13:14:44 +0000
Message-ID: <592563.patch.37ffac239eed@nixpkgs.nixlore.dev>
In-Reply-To: <592563@nixpkgs.nixlore.dev>
References: <592563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592563/commits/37ffac239eed9d6874bae6a20ff08461b53e7d10
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwloc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hw/hwloc/package.nix b/pkgs/by-name/hw/hwloc/package.nix
index 6656868f83f8..60bbc28b439b 100644
--- a/pkgs/by-name/hw/hwloc/package.nix
+++ b/pkgs/by-name/hw/hwloc/package.nix
@@ -15,6 +15,7 @@
   config,
   enableCuda ? config.cudaSupport,
   cudaPackages,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -85,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -113,5 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isCygwin;
+    pkgConfigModules = [ "hwloc" ];
   };
 })
