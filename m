From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aucatctl: enable structuredAttrs, use --replace-fail
Date: Mon, 23 Nov 2026 14:20:31 +0000
Message-ID: <592143.patch.16a53bf6821c@nixpkgs.nixlore.dev>
In-Reply-To: <592143@nixpkgs.nixlore.dev>
References: <592143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592143/commits/16a53bf6821cff80360185c6ef426ca7c496a5d4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aucatctl/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/au/aucatctl/package.nix b/pkgs/by-name/au/aucatctl/package.nix
index 70c8cb192d5c..38429f3a268b 100644
--- a/pkgs/by-name/au/aucatctl/package.nix
+++ b/pkgs/by-name/au/aucatctl/package.nix
@@ -5,7 +5,9 @@
   sndio,
   libbsd,
 }:
-
+let
+  isBSDLike = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isBSD;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aucatctl";
   version = "0.1";
@@ -18,24 +20,28 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     sndio
   ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isBSD) libbsd;
+  ++ lib.optional (!isBSDLike) libbsd;
 
   outputs = [
     "out"
     "man"
   ];
 
-  preBuild = ''
-    makeFlagsArray+=("PREFIX=$out")
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isBSD) ''
-    makeFlagsArray+=(LDADD="-lsndio -lbsd")
+  makeFlags = [
+    "PREFIX=$(out)"
+  ]
+  ++ lib.optionals (!isBSDLike) [
+    "LDADD=-lsndio -lbsd"
+  ];
 
+  preBuild = lib.optionalString (!isBSDLike) ''
     # Fix warning about implicit declaration of function 'strlcpy'
     substituteInPlace aucatctl.c \
-      --replace '#include <string.h>' '#include <bsd/string.h>'
+      --replace-fail '#include <string.h>' '#include <bsd/string.h>'
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Utility that allows to send MIDI messages to control sndiod and/or aucat volumes";
     homepage = "http://www.sndio.org";
