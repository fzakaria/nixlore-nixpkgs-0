From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libxfont_1: drop
Date: Mon, 23 Nov 2026 14:10:33 +0000
Message-ID: <592142.patch.2f4297d86625@nixpkgs.nixlore.dev>
In-Reply-To: <592142@nixpkgs.nixlore.dev>
References: <592142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592142/commits/2f4297d86625bddf37384f7946a4280b1f360ac4
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the last libxfont_1 release was in november 2017, and it has long been
unsupported. libxfont_2 has had numerous security releases since then,
and it seems Very Bad that our lixbfont_1 is completely unpatched. it
seems like most dependents have managed to migrate off in the last
decade, so it seems like *long* past time for this one to go.
---
 pkgs/by-name/li/libxfont_1/package.nix | 75 --------------------------
 pkgs/by-name/li/libxfont_2/package.nix | 14 +++--
 pkgs/top-level/aliases.nix             |  3 +-
 3 files changed, 13 insertions(+), 79 deletions(-)
 delete mode 100644 pkgs/by-name/li/libxfont_1/package.nix

diff --git a/pkgs/by-name/li/libxfont_1/package.nix b/pkgs/by-name/li/libxfont_1/package.nix
deleted file mode 100644
index d3978afcefc7..000000000000
--- a/pkgs/by-name/li/libxfont_1/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libfontenc,
-  xorgproto,
-  freetype,
-  xtrans,
-  zlib,
-  writeScript,
-  testers,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libxfont_1";
-  version = "1.5.4";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://xorg/individual/lib/libXfont-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Gn90kHdMh/IFLRRtHg5kUY0y5oSBhKGGVOjQu1eIMkI=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libfontenc
-    xorgproto
-    freetype
-    xtrans
-    zlib
-  ];
-
-  propagatedBuildInputs = [ xorgproto ];
-
-  # prevents "misaligned_stack_error_entering_dyld_stub_binder"
-  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "CFLAGS=-O0";
-
-  passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname libXfont \
-        --url https://xorg.freedesktop.org/releases/individual/lib/ \
-        | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
-    '';
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "X font handling library for server & utilities";
-    homepage = "https://gitlab.freedesktop.org/xorg/lib/libxfont";
-    license = with lib.licenses; [
-      mit
-      mitOpenGroup
-      hpnd
-      hpndSellVariant
-      # this was originally BSD-3-Clause-UC, however the University of California rescinded
-      # clause 3, the advertising clause, in 1999 effectively reverting it to a BSD-3-Clause
-      bsd3
-    ];
-    maintainers = [ ];
-    pkgConfigModules = [ "xfont" ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/li/libxfont_2/package.nix b/pkgs/by-name/li/libxfont_2/package.nix
index c36f445bfe43..6395a409ba62 100644
--- a/pkgs/by-name/li/libxfont_2/package.nix
+++ b/pkgs/by-name/li/libxfont_2/package.nix
@@ -10,8 +10,6 @@
   zlib,
   writeScript,
   testers,
-  # for inheriting the meta attributes
-  libxfont_1,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxfont_2";
@@ -56,7 +54,17 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    inherit (libxfont_1.meta) description homepage license;
+    description = "X font handling library for server & utilities";
+    homepage = "https://gitlab.freedesktop.org/xorg/lib/libxfont";
+    license = with lib.licenses; [
+      mit
+      mitOpenGroup
+      hpnd
+      hpndSellVariant
+      # this was originally BSD-3-Clause-UC, however the University of California rescinded
+      # clause 3, the advertising clause, in 1999 effectively reverting it to a BSD-3-Clause
+      bsd3
+    ];
     maintainers = [ ];
     pkgConfigModules = [ "xfont2" ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1be81992d801..23591ced2614 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1572,7 +1572,8 @@ mapAliases {
   libXext = libxext; # Added 2026-02-06
   libXfixes = libxfixes; # Added 2026-02-06
   libXfont2 = libxfont_2; # Added 2026-02-06
-  libXfont = libxfont_1; # Added 2026-01-19
+  libXfont = throw "'libXfont' has been removed as it was unmaintained upstream and had many likely security issues. Consider upgrading to 'libxfont_2' instead."; # Added 2026-11-23
+  libxfont_1 = throw "'libxfont_1' has been removed as it was unmaintained upstream and had many likely security issues. Consider upgrading to 'libxfont_2' instead."; # Added 2026-11-23
   libXft = libxft; # Added 2026-02-06
   libXi = libxi; # Added 2026-02-06
   libXinerama = libxinerama; # Added 2026-02-06
