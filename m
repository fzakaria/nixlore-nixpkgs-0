From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lowdown: add pkgConfigModules/testMetaPkgConfig
Date: Tue, 24 Nov 2026 11:37:14 +0000
Message-ID: <592530.patch.e7ab3441f445@nixpkgs.nixlore.dev>
In-Reply-To: <592530@nixpkgs.nixlore.dev>
References: <592530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592530/commits/e7ab3441f44591f69a66c976d48398e853a7ee0b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lowdown/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lo/lowdown/package.nix b/pkgs/by-name/lo/lowdown/package.nix
index 1d4747307087..2228769c58e4 100644
--- a/pkgs/by-name/lo/lowdown/package.nix
+++ b/pkgs/by-name/lo/lowdown/package.nix
@@ -13,6 +13,7 @@
   nix,
   lix,
   lowdown-unsandboxed,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -111,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     # most important consumers in nixpkgs
     inherit nix lix lowdown-unsandboxed;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -121,5 +123,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "lowdown" ];
   };
 })
