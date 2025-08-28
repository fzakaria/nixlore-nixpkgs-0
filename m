From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbrightness: drop
Date: Thu, 28 Aug 2025 20:13:57 +0000
Message-ID: <438015.patch.04c3b27e2616@nixpkgs.nixlore.dev>
In-Reply-To: <438015@nixpkgs.nixlore.dev>
References: <438015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438015/commits/04c3b27e2616584a8a49ecd9816adb869673ed7a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project has not been maintained for 16 years, and this software currently has no maintainer.
---
 pkgs/by-name/xb/xbrightness/package.nix | 53 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/xb/xbrightness/package.nix

diff --git a/pkgs/by-name/xb/xbrightness/package.nix b/pkgs/by-name/xb/xbrightness/package.nix
deleted file mode 100644
index 33aec02c43fe..000000000000
--- a/pkgs/by-name/xb/xbrightness/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  imake,
-  gccmakedep,
-  libX11,
-  libXaw,
-  libXext,
-  libXmu,
-  libXpm,
-  libXxf86vm,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xbrightness";
-  version = "0.3-mika-akk";
-
-  src = fetchurl {
-    url = "https://shallowsky.com/software/xbrightness/xbrightness-${version}.tar.gz";
-    sha256 = "2564dbd393544657cdabe4cbf535d9cfb9abe8edddb1b8cdb1ed4d12f358626e";
-  };
-
-  nativeBuildInputs = [
-    imake
-    gccmakedep
-  ];
-  buildInputs = [
-    libX11
-    libXaw
-    libXext
-    libXmu
-    libXpm
-    libXxf86vm
-  ];
-
-  makeFlags = [
-    "BINDIR=$(out)/bin"
-    "MANPATH=$(out)/share/man"
-  ];
-  installTargets = [
-    "install"
-    "install.man"
-  ];
-
-  meta = {
-    description = "X11 brigthness and gamma software control";
-    homepage = "http://shallowsky.com/software";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "xbrightness";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..5b4d6451ba4d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2459,6 +2459,7 @@ mapAliases {
   xarchive = throw "'xarchive' has been removed due to lack of maintenance upstream. Consider using 'file-roller' instead"; # Added 2024-10-19
   xbmc-retroarch-advanced-launchers = throw "'xbmc-retroarch-advanced-launchers' has been renamed to/replaced by 'kodi-retroarch-advanced-launchers'"; # Converted to throw 2024-10-17
   xboxdrv = throw "'xboxdrv' has been dropped as it has been superseded by an in-tree kernel driver"; # Added 2024-12-25
+  xbrightness = throw "'xbrightness' has been removed as it is unmaintained"; # Added 2025-08-28
   xbursttools = throw "'xbursttools' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-12
   xdg_utils = throw "'xdg_utils' has been renamed to/replaced by 'xdg-utils'"; # Converted to throw 2024-10-17
   xdragon = dragon-drop; # Added 2025-03-22
