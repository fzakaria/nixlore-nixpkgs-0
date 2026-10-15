From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mu: 1.14.3 -> 1.14.4
Date: Thu, 15 Oct 2026 08:23:06 +0000
Message-ID: <574355.patch.df533ae1b5ec@nixpkgs.nixlore.dev>
In-Reply-To: <574355@nixpkgs.nixlore.dev>
References: <574355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574355/commits/df533ae1b5eca2a69df1ad2bbe3a0c0c956b548a
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/djcb/mu/releases/tag/v1.14.4
---
 pkgs/by-name/mu/mu/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mu/package.nix b/pkgs/by-name/mu/mu/package.nix
index 3758f9ed5345..71d9dd002e81 100644
--- a/pkgs/by-name/mu/mu/package.nix
+++ b/pkgs/by-name/mu/mu/package.nix
@@ -4,12 +4,14 @@
   fetchFromGitHub,
   glibcLocales,
   meson,
+  cmake,
   ninja,
   pkg-config,
   python3,
   cld2,
   cli11,
   fmt_11,
+  tl-expected,
   emacs,
   glib,
   gmime3,
@@ -19,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mu";
-  version = "1.14.3";
+  version = "1.14.4";
 
   outputs = [
     "out"
@@ -30,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "djcb";
     repo = "mu";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nDAtegMqKsUiKLQuTY7clFh2oBeW0OrG7LY1yeIW+R4=";
+    hash = "sha256-BZfc5NRh/Z/M85OlSWTOeg0p9zBOIg25/PArgXIGTpQ=";
   };
 
   postPatch = ''
@@ -64,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gmime3
     texinfo
+    tl-expected
     xapian
   ];
 
@@ -78,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     meson
+    # tl-expected is only findable through cmake :(
+    cmake
     ninja
     python3
     glibcLocales
