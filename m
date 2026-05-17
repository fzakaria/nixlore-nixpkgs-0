From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskopen: 1.1.5 -> 2.0.3
Date: Sun, 17 May 2026 03:58:03 +0000
Message-ID: <521152.patch.37a8943f86ea@nixpkgs.nixlore.dev>
In-Reply-To: <521152@nixpkgs.nixlore.dev>
References: <521152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521152/commits/37a8943f86ea93a1378acd7171da1766c1026528
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskopen/package.nix | 35 +++++++++-------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ta/taskopen/package.nix b/pkgs/by-name/ta/taskopen/package.nix
index b46f3d98ec35..9df6743135f3 100644
--- a/pkgs/by-name/ta/taskopen/package.nix
+++ b/pkgs/by-name/ta/taskopen/package.nix
@@ -6,49 +6,36 @@
   which,
   perl,
   perlPackages,
+  buildNimPackage,
+  git,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+buildNimPackage (finalAttrs: {
   pname = "taskopen";
-  version = "1.1.5";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
-    owner = "ValiValpas";
+    owner = "jschlatow";
     repo = "taskopen";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/xf7Ph2KKiZ5lgLKk95nCgw/z9wIBmuWf3QGaNebgHg=";
+    sha256 = "sha256-0SAiSaN9V1JYnyJsWda6unqUlyXRL8y8JHXP4VNAFhM=";
   };
 
-  postPatch = ''
-    # We don't need a DESTDIR and an empty string results in an absolute path
-    # (due to the trailing slash) which breaks the build.
-    sed 's|$(DESTDIR)/||' -i Makefile
-  '';
-
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    which
-  ]
-  ++ (with perlPackages; [
-    JSON
-    perl
-  ]);
 
-  installPhase = ''
-    make PREFIX=$out
-    make PREFIX=$out install
+  buildPhase = ''
+    export HOME=$(pwd)
   '';
 
-  postFixup = ''
-    wrapProgram $out/bin/taskopen \
-         --set PERL5LIB "$PERL5LIB"
+  installPhase = ''
+    make PREFIX=$out install
   '';
 
   meta = {
     description = "Script for taking notes and open urls with taskwarrior";
     mainProgram = "taskopen";
     homepage = "https://github.com/ValiValpas/taskopen";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.winpat ];
   };
