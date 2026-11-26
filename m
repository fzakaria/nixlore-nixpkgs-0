From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libotf: enable structuredAttrs, modernize
Date: Thu, 26 Nov 2026 20:47:19 +0000
Message-ID: <593837.patch.8663084ca75e@nixpkgs.nixlore.dev>
In-Reply-To: <593837@nixpkgs.nixlore.dev>
References: <593837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593837/commits/8663084ca75e9bce13944f7bf89a6c190b1af1e3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libotf/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libotf/package.nix b/pkgs/by-name/li/libotf/package.nix
index e25704c14b21..b256c6e21547 100644
--- a/pkgs/by-name/li/libotf/package.nix
+++ b/pkgs/by-name/li/libotf/package.nix
@@ -7,14 +7,15 @@
   autoreconfHook,
   libxaw,
   freetype,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libotf";
   version = "0.9.16";
 
   src = fetchurl {
-    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";
+    url = "mirror://savannah/m17n/libotf-${finalAttrs.version}.tar.gz";
     sha256 = "0sq6g3xaxw388akws6qrllp3kp2sxgk2dv4j79k6mm52rnihrnv8";
   };
 
@@ -57,14 +58,19 @@ stdenv.mkDerivation rec {
     mkdir -p $dev/bin
     mv $out/bin/libotf-config $dev/bin/
     substituteInPlace $dev/bin/libotf-config \
-      --replace "pkg-config" "${pkg-config}/bin/pkg-config"
+      --replace-fail "pkg-config" "${pkg-config}/bin/pkg-config"
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.nongnu.org/m17n/";
     description = "Multilingual text processing library (libotf)";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ bendlas ];
+    pkgConfigModules = [ "libotf" ];
   };
-}
+})
