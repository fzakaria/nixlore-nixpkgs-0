From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unclutter-xfixes: 1.6 -> 1.6-unstable-2024-11-25, adopt
Date: Sat, 26 Jul 2025 04:35:07 +0000
Message-ID: <428511.patch.066625a5add5@nixpkgs.nixlore.dev>
In-Reply-To: <428511@nixpkgs.nixlore.dev>
References: <428511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428511/commits/066625a5add5ccd2c4f3c2dacfdad5cf16f17d2e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unclutter-xfixes/package.nix | 21 ++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/un/unclutter-xfixes/package.nix b/pkgs/by-name/un/unclutter-xfixes/package.nix
index 4c04befe01c1..a05c5f73e6a8 100644
--- a/pkgs/by-name/un/unclutter-xfixes/package.nix
+++ b/pkgs/by-name/un/unclutter-xfixes/package.nix
@@ -11,17 +11,19 @@
   asciidoc,
   libxslt,
   docbook_xsl,
+
+  unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "unclutter-xfixes";
-  version = "1.6";
+  version = "1.6-unstable-2024-11-25";
 
   src = fetchFromGitHub {
     owner = "Airblader";
     repo = "unclutter-xfixes";
-    rev = "v${version}";
-    sha256 = "sha256-suKmaoJq0PBHZc7NzBQ60JGwJkAtWmvzPtTHWOPJEdc=";
+    rev = "0eb7a8f4365c05d09db048bd1a45f8943c1d5da3";
+    hash = "sha256-ipMifLFCh2vW8D9/KkxWL7W5T5dshRZ5wyQY0wgoaxQ=";
   };
 
   nativeBuildInputs = [
@@ -39,17 +41,20 @@ stdenv.mkDerivation rec {
   ];
 
   prePatch = ''
-    substituteInPlace Makefile --replace 'PKG_CONFIG =' 'PKG_CONFIG ?='
+    substituteInPlace Makefile --replace-fail 'PKG_CONFIG =' 'PKG_CONFIG ?='
   '';
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
     description = "Rewrite of unclutter using the X11 Xfixes extension";
-    platforms = platforms.unix;
+    homepage = "https://github.com/Airblader/unclutter-xfixes";
+    platforms = lib.platforms.unix;
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.ryand56 ];
     mainProgram = "unclutter";
   };
 }
