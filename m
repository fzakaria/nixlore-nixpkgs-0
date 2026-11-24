From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onetbb: add pkgConfigModules/testMetaPkgConfig
Date: Tue, 24 Nov 2026 12:43:29 +0000
Message-ID: <592553.patch.acfa44553b30@nixpkgs.nixlore.dev>
In-Reply-To: <592553@nixpkgs.nixlore.dev>
References: <592553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592553/commits/acfa44553b303a343b88c5e25910b6d626a4d496
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onetbb/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index 1024d1f5805e..12b2d7a04859 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -7,6 +7,7 @@ args@{
   ninja,
   pkg-config,
   ctestCheckHook,
+  testers,
 }:
 let
   # The behavior of OneTBB does not change if it is built with hwloc with support for CUDA.
@@ -104,6 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
     HWLOC_SYNTHETIC = "node:1 core:1 pu:1";
   };
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -126,5 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
       thoughtpolice
       AAAAAASomeThingsFailToEvaluate
     ];
+    pkgConfigModules = [ "tbb" ];
   };
 })
