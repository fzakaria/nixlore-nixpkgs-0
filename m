From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fontconfig: add `man` output
Date: Tue, 09 Jun 2026 22:54:23 +0000
Message-ID: <530122.patch.90521881dd72@nixpkgs.nixlore.dev>
In-Reply-To: <530122@nixpkgs.nixlore.dev>
References: <530122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530122/commits/90521881dd721b533d2007ee2d5137e23d194631
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also re-enable huger man pages.

This shrinks `bin` output by 48K and creates a 952K `man` output.
---
 pkgs/development/libraries/fontconfig/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index c4e43e703aa8..37786c3c8781 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
     "lib"
     "out"
+    "man"
   ]; # $out contains all the config
 
   # GitLab repositrory does not include pre-generated man pages.
@@ -88,9 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
       ${./make-fonts-conf.xsl} $out/etc/fonts/fonts.conf \
       > fonts.conf.tmp
     mv fonts.conf.tmp $out/etc/fonts/fonts.conf
-    # We don't keep section 3 of the manpages, as they are quite large and
-    # probably not so useful.
-    rm -r $bin/share/man/man3
   '';
 
   nativeInstallCheckInputs = [
@@ -102,8 +100,9 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    [ -d "$bin/share/man/man1" ]
-    [ -d "$bin/share/man/man5" ]
+    [ -d "$man/share/man/man1" ]
+    [ -d "$man/share/man/man3" ]
+    [ -d "$man/share/man/man5" ]
     echo "man pages exist"
 
     runHook postInstallCheck
