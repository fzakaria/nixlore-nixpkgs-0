From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libuchardet: add pkgConfigModules and cmakeConfigModules
Date: Mon, 30 Nov 2026 15:10:28 +0000
Message-ID: <595610.patch.33630f0b27de@nixpkgs.nixlore.dev>
In-Reply-To: <595610@nixpkgs.nixlore.dev>
References: <595610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595610/commits/33630f0b27de7ce501128bec343c09227ac83384
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuchardet/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libuchardet/package.nix b/pkgs/by-name/li/libuchardet/package.nix
index 3b80d76981c4..c1732cbe5d3b 100644
--- a/pkgs/by-name/li/libuchardet/package.nix
+++ b/pkgs/by-name/li/libuchardet/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   cmake,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +38,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isi686; # tests fail on i686
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -46,5 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mpl11;
     maintainers = [ ];
     platforms = with lib.platforms; unix;
+    pkgConfigModules = [ "uchardet" ];
+    cmakeConfigModules = [ "uchardet" ];
   };
 })
