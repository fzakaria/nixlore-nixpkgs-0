From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libass: enable strictDeps, structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 11:15:57 +0000
Message-ID: <593573.patch.d4f232419b68@nixpkgs.nixlore.dev>
In-Reply-To: <593573@nixpkgs.nixlore.dev>
References: <593573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593573/commits/d4f232419b68459f18b9518cf2adccb7973dbc49
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libass/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index ac1199162deb..a63064fb406c 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -11,6 +11,7 @@
   fontconfig ? null, # fontconfig support
   largeTilesSupport ? false, # Use larger tiles in the rasterizer
   libiconv,
+  testers,
 }:
 
 assert fontconfigSupport -> fontconfig != null;
@@ -46,11 +47,17 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional fontconfigSupport fontconfig;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Portable ASS/SSA subtitle renderer";
     homepage = "https://github.com/libass/libass";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
     maintainers = [ ];
+    pkgConfigModules = [ "libass" ];
   };
 })
