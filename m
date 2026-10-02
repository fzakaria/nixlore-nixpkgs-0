From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pstoedit: 4.02 -> 4.3
Date: Fri, 02 Oct 2026 12:23:38 +0000
Message-ID: <569425.patch.f7584dee67f5@nixpkgs.nixlore.dev>
In-Reply-To: <569425@nixpkgs.nixlore.dev>
References: <569425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569425/commits/f7584dee67f50aa7bcfb1361dc18714acbd53825
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pstoedit/package.nix | 38 ++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ps/pstoedit/package.nix b/pkgs/by-name/ps/pstoedit/package.nix
index 3442174e6b8c..e0699a942f96 100644
--- a/pkgs/by-name/ps/pstoedit/package.nix
+++ b/pkgs/by-name/ps/pstoedit/package.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   lib,
   zlib,
@@ -12,30 +12,44 @@
   libwebp,
   libiconv,
   makeWrapper,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pstoedit";
-  version = "4.02";
+  version = "4.3";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/pstoedit/pstoedit-${finalAttrs.version}.tar.gz";
-    hash = "sha256-VYi0MtLGsq2YKLRJFepYE/+aOjMSpB+g3kw43ayd9y8=";
+  src = fetchFromGitHub {
+    owner = "woglu";
+    repo = "pstoedit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wodTvVbsouSjH5JDJ2ELlq5p7HRfNwN457gb6tRAkBg=";
   };
 
-  postPatch = ''
-    # don't use gnu-isms like link.h on macos
-    substituteInPlace src/pstoedit.cpp --replace-fail '#ifndef _MSC_VER' '#if !defined(_MSC_VER) && !defined(__APPLE__)'
-  '';
-
   outputs = [
     "out"
     "dev"
   ];
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
+    autoreconfHook
   ];
+
+  env.LANG = "C";
+
+  # https://github.com/woglu/pstoedit/issues/7
+  preConfigure = ''
+    touch doc/pstoedit.1 doc/pstoedit.pdf doc/pstoedit.htm
+  '';
+
+  # https://github.com/woglu/pstoedit/blob/v4.3/.github/workflows/c-cpp.yml#L21
+  appendConfigureFlags = [
+    "--disable-check_for_gs"
+    "--enable-docs=no"
+  ];
+
   buildInputs = [
     zlib
     ghostscript
@@ -50,13 +64,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
+    make clean
+    sh rm_generated.sh
     wrapProgram $out/bin/pstoedit \
       --prefix PATH : ${lib.makeBinPath [ ghostscript ]}
   '';
 
   meta = {
     description = "Translates PostScript and PDF graphics into other vector formats";
-    homepage = "https://sourceforge.net/projects/pstoedit/";
+    homepage = "https://github.com/woglu/pstoedit";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = lib.platforms.unix;
