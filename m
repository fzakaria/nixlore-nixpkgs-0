From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] util-macros: don't propegate tools
Date: Mon, 18 Aug 2025 09:55:23 +0000
Message-ID: <434691.patch.260eef77c307@nixpkgs.nixlore.dev>
In-Reply-To: <434691@nixpkgs.nixlore.dev>
References: <434691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434691/commits/260eef77c3075eb3fc02e8475147d6940ec837d2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/util-macros/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/ut/util-macros/package.nix b/pkgs/by-name/ut/util-macros/package.nix
index a6ff12c619b1..08b724b23c5d 100644
--- a/pkgs/by-name/ut/util-macros/package.nix
+++ b/pkgs/by-name/ut/util-macros/package.nix
@@ -3,9 +3,6 @@
   stdenv,
   fetchurl,
   pkg-config,
-  automake,
-  autoconf,
-  libtool,
   testers,
   writeScript,
 }:
@@ -22,13 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  # not needed for releases, we propagate the needed tools
-  propagatedNativeBuildInputs = [
-    automake
-    autoconf
-    libtool
-  ];
-
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = writeScript "update-${finalAttrs.pname}" ''
