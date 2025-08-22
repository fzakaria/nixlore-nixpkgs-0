From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xearth: drop
Date: Fri, 22 Aug 2025 08:11:19 +0000
Message-ID: <435813.patch.ffe4d716c216@nixpkgs.nixlore.dev>
In-Reply-To: <435813@nixpkgs.nixlore.dev>
References: <435813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435813/commits/ffe4d716c216e6e980eb98a74b11303d5e93b87c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream software has not been maintained for decades and no longer functions properly.
---
 pkgs/by-name/xe/xearth/package.nix | 60 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/xe/xearth/package.nix

diff --git a/pkgs/by-name/xe/xearth/package.nix b/pkgs/by-name/xe/xearth/package.nix
deleted file mode 100644
index ea04c83408a4..000000000000
--- a/pkgs/by-name/xe/xearth/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  imake,
-  gccmakedep,
-  libXt,
-  libXext,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xearth";
-  version = "1.1";
-
-  src = fetchurl {
-    url = "http://xearth.org/${pname}-${version}.tar.gz";
-    hash = "sha256-vLFAfMNbP23TYGssYHInO2qRLL2e0a4i+y0maUVBMJw=";
-  };
-
-  postPatch = "sed -i '48i #include <stdlib.h>' gifout.c";
-
-  nativeBuildInputs = [
-    imake
-    gccmakedep
-  ];
-
-  buildInputs = [
-    libXt
-    libXext
-  ];
-
-  installFlags = [
-    "DESTDIR=$(out)/"
-    "BINDIR=bin"
-    "MANDIR=man/man1"
-  ];
-
-  installTargets = [
-    "install"
-    "install.man"
-  ];
-
-  meta = {
-    description = "Set the X root window to an image of the Earth";
-    mainProgram = "xearth";
-    homepage = "https://xearth.org";
-    longDescription = ''
-      Xearth  sets  the X root window to an image of the Earth, as seen from your favorite vantage point in space,
-      correctly shaded for the current position of the Sun.
-      By default, xearth updates the displayed image every  five  minutes.
-    '';
-    maintainers = with lib.maintainers; [ mafo ];
-    license = {
-      fullName = "xearth license";
-      url = "https://xearth.org/copyright.html";
-      free = true;
-    };
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 56f14e523835..dc424bf66e7f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2376,6 +2376,7 @@ mapAliases {
   xbursttools = throw "'xbursttools' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-12
   xdg_utils = throw "'xdg_utils' has been renamed to/replaced by 'xdg-utils'"; # Converted to throw 2024-10-17
   xdragon = dragon-drop; # Added 2025-03-22
+  xearth = throw "'xearth' has been removed as it was unmaintained"; # Added 2025-08-22
   xen-light = throw "'xen-light' has been renamed to/replaced by 'xen-slim'"; # Added 2024-06-30
   xen-slim = throw "'xen-slim' has been renamed to 'xen'. The old Xen package with built-in components no longer exists"; # Added 2024-10-05
   xen_4_16 = throw "While Xen 4.16 was still security-supported when it was removed from Nixpkgs, it would have reached its End of Life a couple of days after NixOS 24.11 released. To avoid shipping an insecure version of Xen, the Xen Project Hypervisor Maintenance Team decided to delete the derivation entirely"; # Added 2024-10-05
