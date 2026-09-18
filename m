From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tclPackages.expect_5: modernize
Date: Fri, 18 Sep 2026 12:39:46 +0000
Message-ID: <564577.patch.72bbb59dc983@nixpkgs.nixlore.dev>
In-Reply-To: <564577@nixpkgs.nixlore.dev>
References: <564577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564577/commits/72bbb59dc983e9c682a121662089cb71bea13c64
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need explicit strictDeps, mkTclDerivation takes care of that.
---
 .../tcl-modules/by-name/ex/expect_5/package.nix        | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
index 6c0a44a5fae9..14c2d259a0b2 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
@@ -11,12 +11,12 @@
   replaceVars,
 }:
 
-tcl.mkTclDerivation rec {
+tcl.mkTclDerivation (finalAttrs: {
   pname = "expect";
   version = "5.45.4";
 
   src = fetchurl {
-    url = "mirror://sourceforge/expect/Expect/${version}/expect${version}.tar.gz";
+    url = "mirror://sourceforge/expect/Expect/${finalAttrs.version}/expect${finalAttrs.version}.tar.gz";
     hash = "sha256-Safag7C92fRtBKBN7sGcd2e7mjI+QMR4H4nK92C5LDQ=";
   };
 
@@ -54,8 +54,6 @@ tcl.mkTclDerivation rec {
     bashNonInteractive
   ];
 
-  strictDeps = true;
-
   env = {
     NIX_CFLAGS_COMPILE = toString (
       # Needed to avoid errors when building with GCC 15.
@@ -69,7 +67,7 @@ tcl.mkTclDerivation rec {
 
   postInstall = ''
     tclWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ tcl ]})
-    ${lib.optionalString stdenv.hostPlatform.isDarwin "tclWrapperArgs+=(--prefix DYLD_LIBRARY_PATH : $out/lib/expect${version})"}
+    ${lib.optionalString stdenv.hostPlatform.isDarwin "tclWrapperArgs+=(--prefix DYLD_LIBRARY_PATH : $out/lib/expect${finalAttrs.version})"}
   '';
 
   tclRequiresCheck = [ "Expect" ];
@@ -88,4 +86,4 @@ tcl.mkTclDerivation rec {
     maintainers = with lib.maintainers; [ fgaz ];
     broken = tcl.isTcl9;
   };
-}
+})
