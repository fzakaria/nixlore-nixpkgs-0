From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] planetary_annihilation: drop
Date: Thu, 23 Jul 2026 14:52:41 +0000
Message-ID: <544888.patch.d4a74ded194c@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/d4a74ded194c8f72845d56a39e9d11fe9334022a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package is out of date, unmaintained, and depends on gtk2, gnome 2
gtksourceview, and many other outdated things.
---
 .../pl/planetary_annihilation/package.nix     | 119 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 119 deletions(-)
 delete mode 100644 pkgs/by-name/pl/planetary_annihilation/package.nix

diff --git a/pkgs/by-name/pl/planetary_annihilation/package.nix b/pkgs/by-name/pl/planetary_annihilation/package.nix
deleted file mode 100644
index 93c098f1140a..000000000000
--- a/pkgs/by-name/pl/planetary_annihilation/package.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  patchelf,
-  makeWrapper,
-  gtk2,
-  glib,
-  udev,
-  alsa-lib,
-  atk,
-  nspr,
-  fontconfig,
-  cairo,
-  pango,
-  nss,
-  freetype,
-  gnome2,
-  gdk-pixbuf,
-  curl,
-  systemd,
-  libxrender,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
-  libx11,
-  requireFile,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "planetary-annihalation";
-  version = "62857";
-
-  src = requireFile {
-    message = "This file has to be downloaded manually via nix-prefetch-url.";
-    name = "PA_Linux_${version}.tar.bz2";
-    sha256 = "0imi3k5144dsn3ka9khx3dj76klkw46ga7m6rddqjk4yslwabh3k";
-  };
-
-  nativeBuildInputs = [
-    patchelf
-    makeWrapper
-  ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,lib}
-
-    cp -R * $out/
-    mv $out/*.so $out/lib
-    ln -s $out/PA $out/bin/PA
-
-    ln -s ${systemd}/lib/libudev.so.1 $out/lib/libudev.so.0
-
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$out/PA"
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${
-      lib.makeLibraryPath [
-        stdenv.cc.cc
-        libxdamage
-        libxfixes
-        gtk2
-        glib
-        stdenv.cc.libc
-        "$out"
-        libxext
-        pango
-        udev
-        libx11
-        libxcomposite
-        alsa-lib
-        atk
-        nspr
-        fontconfig
-        cairo
-        pango
-        nss
-        freetype
-        gnome2.GConf
-        gdk-pixbuf
-        libxrender
-      ]
-    }:${lib.getLib stdenv.cc.cc}/lib64:${stdenv.cc.libc}/lib64" "$out/host/CoherentUI_Host"
-
-    wrapProgram $out/PA --prefix LD_LIBRARY_PATH : "${
-      lib.makeLibraryPath [
-        stdenv.cc.cc
-        stdenv.cc.libc
-        libx11
-        libxcursor
-        gtk2
-        glib
-        curl
-        "$out"
-      ]
-    }:${lib.getLib stdenv.cc.cc}/lib64:${stdenv.cc.libc}/lib64"
-
-    for f in $out/lib/*; do
-      patchelf --set-rpath "${
-        lib.makeLibraryPath [
-          stdenv.cc.cc
-          curl
-          libx11
-          stdenv.cc.libc
-          libxcursor
-          "$out"
-        ]
-      }:${lib.getLib stdenv.cc.cc}/lib64:${stdenv.cc.libc}/lib64" $f
-    done
-  '';
-
-  meta = {
-    homepage = "http://www.uberent.com/pa/";
-    description = "Next-generation RTS that takes the genre to a planetary scale";
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 89460647eaae..030eceafdd3c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1929,6 +1929,7 @@ mapAliases {
   pkgsx86_64Darwin = throw "pkgsx86_64Darwin has been removed, as support for the platform has been dropped; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11"; # Added 2026-06-21
   plandex = throw "plandex has been removed, as it is not maintained anymore"; # Added 2026-05-18
   plandex-server = throw "plandex has been removed, as it is not maintained anymore"; # Added 2026-05-18
+  planetary_annihilation = throw "'planetary_annihilation' has been removed, as it was outdated and unmaintained in Nixpkgs"; # Added 2026-07-23
   plano-theme = throw "'plano-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   plant-it = throw "plant-it backend was discontinued in september 2025"; # Added 2026-01-30
   plant-it-frontend = throw "plant-it-frontend has been presented as being Android-only since the server-side was discontinued in september 2025"; # Added 2026-01-30
