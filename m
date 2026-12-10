From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavc1394: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 11:24:16 +0000
Message-ID: <600294.patch.dd697f708c54@nixpkgs.nixlore.dev>
In-Reply-To: <600294@nixpkgs.nixlore.dev>
References: <600294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600294/commits/dd697f708c54aeedd77f839161770f83368d0921
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libavc1394/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libavc1394/package.nix b/pkgs/by-name/li/libavc1394/package.nix
index a51d65ab76b1..f505fe11b9e0 100644
--- a/pkgs/by-name/li/libavc1394/package.nix
+++ b/pkgs/by-name/li/libavc1394/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libraw1394,
   argp-standalone,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,21 +14,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/libavc1394/libavc1394-${finalAttrs.version}.tar.gz";
-    sha256 = "0lsv46jdqvdx5hx92v0z2cz3yh6212pz9gk0k3513sbaa04zzcbw";
+    hash = "sha256-fLH/CVBq6RHKmGC+9K8IwkA/PhMfbJE6LL1t3KQhW1M=";
   };
 
   buildInputs = lib.optional stdenv.hostPlatform.isMusl argp-standalone;
   nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [ libraw1394 ];
 
+  strictDeps = true;
+
   env = lib.optionalAttrs stdenv.hostPlatform.isMusl {
     NIX_LDFLAGS = "-largp";
   };
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Programming interface for the 1394 Trade Association AV/C (Audio/Video Control) Digital Interface Command Set";
     homepage = "https://sourceforge.net/projects/libavc1394/";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libavc1394" ];
   };
 })
