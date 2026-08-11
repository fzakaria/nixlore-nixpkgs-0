From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] smuxi: drop guiSupport
Date: Tue, 11 Aug 2026 00:01:47 +0000
Message-ID: <551309.patch.bdb3b8ef47c5@nixpkgs.nixlore.dev>
In-Reply-To: <551309@nixpkgs.nixlore.dev>
References: <551309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551309/commits/bdb3b8ef47c5cb67e26e04ea8a37490b574b5757
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

smuxi's gui requires gtk-sharp-2_0, which is being removed as part of
the gtk 2 removal in nixpkgs. accordingly, we drop the gui support while
keeping around the rest of the package.
---
 pkgs/by-name/sm/smuxi/package.nix | 29 +----------------------------
 1 file changed, 1 insertion(+), 28 deletions(-)

diff --git a/pkgs/by-name/sm/smuxi/package.nix b/pkgs/by-name/sm/smuxi/package.nix
index bda6517471dd..d4685e451cd9 100644
--- a/pkgs/by-name/sm/smuxi/package.nix
+++ b/pkgs/by-name/sm/smuxi/package.nix
@@ -13,10 +13,6 @@
   stfl,
   makeWrapper,
   lib,
-  guiSupport ? true,
-  gtk-sharp-2_0,
-  gdk-pixbuf,
-  pango,
 }:
 
 stdenv.mkDerivation rec {
@@ -46,12 +42,6 @@ stdenv.mkDerivation rec {
     gettext
     mono
     stfl
-  ]
-  ++ lib.optionals guiSupport [
-    gtk-sharp-2_0
-    # loaded at runtime by GTK#
-    gdk-pixbuf
-    pango
   ];
 
   preConfigure = ''
@@ -61,8 +51,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--disable-frontend-gnome"
     "--enable-frontend-stfl"
-  ]
-  ++ lib.optional guiSupport "--enable-frontend-gnome";
+  ];
 
   postInstall = ''
     makeWrapper "${mono}/bin/mono" "$out/bin/smuxi-message-buffer" \
@@ -95,16 +84,11 @@ stdenv.mkDerivation rec {
 
     makeWrapper "${mono}/bin/mono" "$out/bin/smuxi-frontend-gnome" \
       --add-flags "$out/lib/smuxi/smuxi-frontend-gnome.exe" \
-      --prefix MONO_GAC_PREFIX : ${if guiSupport then gtk-sharp-2_0 else ""} \
       --prefix ${runtimeLoaderEnvVariableName} : ${
         lib.makeLibraryPath [
           gettext
           glib
           sqlite
-          gtk-sharp-2_0
-          gtk-sharp-2_0.gtk
-          gdk-pixbuf
-          pango
         ]
       }
 
@@ -112,17 +96,6 @@ stdenv.mkDerivation rec {
     mkdir -p $out/lib/smuxi/
     cp -a lib/log4net.dll $out/lib/smuxi/
     cp -a lib/Nini.dll $out/lib/smuxi/
-
-    # install GTK+ icon theme on Darwin
-    ${
-      if guiSupport && stdenv.hostPlatform.isDarwin then
-        "
-      mkdir -p $out/lib/smuxi/icons/
-      cp -a images/Smuxi-Symbolic $out/lib/smuxi/icons/
-    "
-      else
-        ""
-    }
   '';
 
   meta = {
