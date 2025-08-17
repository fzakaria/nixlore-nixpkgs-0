From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gxneur: remove
Date: Sun, 17 Aug 2025 03:40:15 +0000
Message-ID: <434369.patch.cd1e55c7f227@nixpkgs.nixlore.dev>
In-Reply-To: <434369@nixpkgs.nixlore.dev>
References: <434369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434369/commits/cd1e55c7f2279044098b671926804893520498b0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gxneur/default.nix | 56 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  4 --
 3 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/misc/gxneur/default.nix

diff --git a/pkgs/applications/misc/gxneur/default.nix b/pkgs/applications/misc/gxneur/default.nix
deleted file mode 100644
index 4fecff22e3c7..000000000000
--- a/pkgs/applications/misc/gxneur/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  intltool,
-  gtk2,
-  xorg,
-  glib,
-  xneur,
-  libglade,
-  GConf,
-  libappindicator-gtk2,
-  pcre,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gxneur";
-  version = "0.20.0";
-
-  src = fetchurl {
-    url = "https://github.com/AndrewCrewKuznetsov/xneur-devel/raw/f66723feb272c68f7c22a8bf0dbcafa5e3a8a5ee/dists/${version}/gxneur_${version}.orig.tar.gz";
-    sha256 = "0avmhdcj0hpr55fc0iih8fjykmdhn34c8mwdnqvl8jh4nhxxchxr";
-  };
-
-  # glib-2.62 deprecations
-  env.NIX_CFLAGS_COMPILE = "-DGLIB_DISABLE_DEPRECATION_WARNINGS";
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ];
-  buildInputs = [
-    xorg.libX11
-    glib
-    gtk2
-    xorg.libXpm
-    xorg.libXt
-    xorg.libXext
-    xneur
-    libglade
-    GConf
-    pcre
-    libappindicator-gtk2
-  ];
-
-  meta = with lib; {
-    description = "GUI for XNEUR keyboard layout switcher";
-    platforms = platforms.linux;
-    license = with licenses; [
-      gpl2
-      gpl3
-    ];
-    mainProgram = "gxneur";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 19f5a0cdd10d..9ec3197d249a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1073,6 +1073,7 @@ mapAliases {
   guardian-agent = throw "'guardian-agent' has been removed, as it hasn't been maintained upstream in years and accumulated many vulnerabilities"; # Added 2024-06-09
   guile-disarchive = disarchive; # Added 2023-10-27
   gutenprintBin = gutenprint-bin; # Added 2025-08-21
+  gxneur = throw "'gxneur' has been removed due to lack of maintenance and reliance on gnome2 and 2to3."; # Added 2025-08-17
 
   ### H ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea1ae4d38951..28c449163d8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13836,10 +13836,6 @@ with pkgs;
           ;
       };
 
-  gxneur = callPackage ../applications/misc/gxneur {
-    inherit (gnome2) libglade GConf;
-  };
-
   xournalpp = callPackage ../applications/graphics/xournalpp {
     lua = lua5_3;
   };
