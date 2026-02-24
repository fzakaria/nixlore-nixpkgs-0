From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopusenc: 0.2.1 -> 0.3
Date: Tue, 24 Feb 2026 18:26:48 +0000
Message-ID: <493745.patch.9bc28d4130f5@nixpkgs.nixlore.dev>
In-Reply-To: <493745@nixpkgs.nixlore.dev>
References: <493745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493745/commits/9bc28d4130f560cc24d6dbe1f7691fbf8b99e913
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopusenc/package.nix | 29 ++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libopusenc/package.nix b/pkgs/by-name/li/libopusenc/package.nix
index d4d5653efa9c..abd63dea0a85 100644
--- a/pkgs/by-name/li/libopusenc/package.nix
+++ b/pkgs/by-name/li/libopusenc/package.nix
@@ -1,35 +1,52 @@
 {
   lib,
   stdenv,
-  fetchurl,
   pkg-config,
   libopus,
+  testers,
+  autoreconfHook,
+  fetchFromGitLab,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopusenc";
-  version = "0.2.1";
+  version = "0.3";
 
-  src = fetchurl {
-    url = "mirror://mozilla/opus/libopusenc-${finalAttrs.version}.tar.gz";
-    sha256 = "1ffb0vhlymlsq70pxsjj0ksz77yfm2x0a1x8q50kxmnkm1hxp642";
+  src = fetchFromGitLab {
+    domain = "gitlab.xiph.org";
+    owner = "xiph";
+    repo = "libopusenc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-n4wmIUyCNPpgHhyRpv4Xpw292M6XRFhQtuY77x6+7JA=";
   };
 
+  postPatch = ''
+    echo PACKAGE_VERSION="${finalAttrs.version}" > ./package_version
+  '';
+
   outputs = [
     "out"
     "dev"
+    "doc"
   ];
 
   doCheck = true;
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
   buildInputs = [ libopus ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Library for encoding .opus audio files and live streams";
     license = lib.licenses.bsd3;
     homepage = "https://www.opus-codec.org/";
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libopusenc" ];
     maintainers = with lib.maintainers; [ pmiddend ];
   };
 })
