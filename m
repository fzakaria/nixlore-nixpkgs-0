From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shishi: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 09:54:13 +0000
Message-ID: <593526.patch.d24700d53d81@nixpkgs.nixlore.dev>
In-Reply-To: <593526@nixpkgs.nixlore.dev>
References: <593526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593526/commits/d24700d53d817b937e850d936e54f570afee4ef2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shishi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix
index 4672526cae4f..ed6f3ec832ff 100644
--- a/pkgs/by-name/sh/shishi/package.nix
+++ b/pkgs/by-name/sh/shishi/package.nix
@@ -15,6 +15,7 @@
   useGnutls ? lib.meta.availableOn stdenv.hostPlatform gnutls,
   gnutls,
   pkgsStatic,
+  testers,
 }:
 
 let
@@ -93,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       static = pkgsStatic.shishi;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
   };
 
@@ -104,5 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "shishi" ];
   };
 })
