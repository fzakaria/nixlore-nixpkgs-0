From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fossil: 2.27 -> 2.28
Date: Sat, 14 Mar 2026 15:03:21 +0000
Message-ID: <499844.patch.acf834a27429@nixpkgs.nixlore.dev>
In-Reply-To: <499844@nixpkgs.nixlore.dev>
References: <499844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499844/commits/acf834a2742953bf5b2924806b3fd7455bbeee2a
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove preCheck (not needed anymore)
---
 pkgs/applications/version-management/fossil/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
index de40bb9a3e5a..d39d347770e0 100644
--- a/pkgs/applications/version-management/fossil/default.nix
+++ b/pkgs/applications/version-management/fossil/default.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fossil";
-  version = "2.27";
+  version = "2.28";
 
   src = fetchurl {
     url = "https://www.fossil-scm.org/home/tarball/version-${finalAttrs.version}/fossil-${finalAttrs.version}.tar.gz";
-    hash = "sha256-XzP5IKhlYi+ZBpWrKO7xc2Nb4i0ylYctd2aUG8S31DQ=";
+    hash = "sha256-y5joXR+QZAyYniRSHpD+vJjtjuPyZj2Lg6RFsVvMg9M=";
   };
 
   # required for build time tool `./tools/translate.c`
@@ -55,11 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     export USER=nonexistent-but-specified-user
   '';
 
-  # see https://fossil-scm.org/home/vinfo/4619d2efab946460?diff=1
-  preCheck = ''
-    mv test/settings.test test/settings.test.off
-  '';
-
   installPhase = ''
     mkdir -p $out/bin
     INSTALLDIR=$out/bin make install
