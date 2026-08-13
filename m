From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] atasm: use finalAttrs
Date: Thu, 13 Aug 2026 20:20:26 +0000
Message-ID: <552408.patch.1733341ca54c@nixpkgs.nixlore.dev>
In-Reply-To: <552408@nixpkgs.nixlore.dev>
References: <552408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552408/commits/1733341ca54cabc1e1ff0b71988c7b3f2aca3682
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atasm/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/at/atasm/package.nix b/pkgs/by-name/at/atasm/package.nix
index 06545ebbd68c..f4bd171d2869 100644
--- a/pkgs/by-name/at/atasm/package.nix
+++ b/pkgs/by-name/at/atasm/package.nix
@@ -5,14 +5,14 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "atasm";
   version = "1.29";
 
   src = fetchFromGitHub {
     owner = "CycoPH";
     repo = "atasm";
-    rev = "V${version}";
+    rev = "V${finalAttrs.version}";
     hash = "sha256-TGSmlNz8kxsHlIhq4ZNDBU8uhpsZGK0oEp2qD4SndE8=";
   };
 
@@ -43,24 +43,24 @@ stdenv.mkDerivation rec {
 
   preInstall = ''
     mkdir -p $out/bin/
-    install -d $out/share/doc/${pname} $out/man/man1
+    install -d $out/share/doc/atasm $out/man/man1
     installFlagsArray+=(
       DESTDIR=$out/bin/
-      DOCDIR=$out/share/doc/${pname}
+      DOCDIR=$out/share/doc/atasm
       MANDIR=$out/man/man1
     )
   '';
 
   postInstall = ''
-    mv docs/* $out/share/doc/${pname}
+    mv docs/* $out/share/doc/atasm
   '';
 
   meta = {
     homepage = "https://github.com/CycoPH/atasm";
     description = "Commandline 6502 assembler compatible with Mac/65";
     license = lib.licenses.gpl2Plus;
-    changelog = "https://github.com/CycoPH/atasm/releases/tag/V${version}";
+    changelog = "https://github.com/CycoPH/atasm/releases/tag/V${finalAttrs.version}";
     maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
-}
+})
