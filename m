From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libgestures: drop
Date: Sat, 09 May 2026 16:30:42 +0000
Message-ID: <518434.patch.1c3d7f78240d@nixpkgs.nixlore.dev>
In-Reply-To: <518434@nixpkgs.nixlore.dev>
References: <518434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518434/commits/1c3d7f78240d42f9d5c45824292a9a01b04294a7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgestures is broken [1] and has seen no upstream changes since
January 2016 [2].

[1] https://hydra.nixos.org/build/327026929
[2] https://github.com/hugegreenbug/libgestures
---
 pkgs/by-name/li/libgestures/include-fix.patch | 12 -----
 pkgs/by-name/li/libgestures/package.nix       | 45 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/li/libgestures/include-fix.patch
 delete mode 100644 pkgs/by-name/li/libgestures/package.nix

diff --git a/pkgs/by-name/li/libgestures/include-fix.patch b/pkgs/by-name/li/libgestures/include-fix.patch
deleted file mode 100644
index 851be4771434..000000000000
--- a/pkgs/by-name/li/libgestures/include-fix.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ur a/include/gestures/include/finger_metrics.h b/include/gestures/include/finger_metrics.h
---- a/include/gestures/include/finger_metrics.h    1970-01-01 09:00:01.000000000 +0900
-+++ b/include/gestures/include/finger_metrics.h    2018-12-01 16:58:51.590718511 +0900
-@@ -5,6 +5,8 @@
- #ifndef GESTURES_FINGER_METRICS_H_
- #define GESTURES_FINGER_METRICS_H_
- 
-+#include <math.h>
-+
- #include "gestures/include/gestures.h"
- #include "gestures/include/prop_registry.h"
-#include "gestures/include/vector.h"
diff --git a/pkgs/by-name/li/libgestures/package.nix b/pkgs/by-name/li/libgestures/package.nix
deleted file mode 100644
index 8d76910e4b7b..000000000000
--- a/pkgs/by-name/li/libgestures/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  glib,
-  jsoncpp,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libgestures";
-  version = "2.0.1";
-  src = fetchFromGitHub {
-    owner = "hugegreenbug";
-    repo = "libgestures";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0dfvads2adzx4k8cqc1rbwrk1jm2wn9wl2jk51m26xxpmh1g0zab";
-  };
-  patches = [ ./include-fix.patch ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace -Werror -Wno-error \
-      --replace '$(DESTDIR)/usr/include' '$(DESTDIR)/include'
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    glib
-    jsoncpp
-  ];
-
-  makeFlags = [
-    "DESTDIR=$(out)"
-    "LIBDIR=/lib"
-  ];
-
-  meta = {
-    description = "ChromiumOS libgestures modified to compile for Linux";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-    homepage = "https://chromium.googlesource.com/chromiumos/platform/gestures";
-    maintainers = with lib.maintainers; [ kcalvinalvin ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9d462edeaa71..926162f9aa7e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1101,6 +1101,7 @@ mapAliases {
   libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
   libgda = throw "'libgda' has been renamed to/replaced by 'libgda5'"; # Converted to throw 2025-10-27
   libGDSII = libgdsii; # Added 2026-02-08
+  libgestures = throw "'libgestures' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-09
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
