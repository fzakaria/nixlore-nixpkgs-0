From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosmore: drop
Date: Sun, 26 Jul 2026 12:51:30 +0000
Message-ID: <545942.patch.b91bf0fda91a@nixpkgs.nixlore.dev>
In-Reply-To: <545942@nixpkgs.nixlore.dev>
References: <545942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545942/commits/b91bf0fda91a749d58e78fbb89d5ed446bc45e1d
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gosmore/package.nix           | 54 -------------------
 .../go/gosmore/pointer_int_comparison.patch   | 11 ----
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/go/gosmore/package.nix
 delete mode 100644 pkgs/by-name/go/gosmore/pointer_int_comparison.patch

diff --git a/pkgs/by-name/go/gosmore/package.nix b/pkgs/by-name/go/gosmore/package.nix
deleted file mode 100644
index 57c9158f9eff..000000000000
--- a/pkgs/by-name/go/gosmore/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libxml2,
-  gtk2,
-  curl,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gosmore";
-  version = "0-unstable-2014-03-17";
-
-  src = fetchFromGitHub {
-    owner = "openstreetmap";
-    repo = "svn-archive";
-    rev = "89b1fbfbc9e9a8b5e78795fd40bdfa60550322fc";
-    sparseCheckout = [ "applications/rendering/gosmore" ];
-    hash = "sha256-MfuJVsyGWspGNAFD6Ktbbyawb4bPwUITe7WkyFs6JxI=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/applications/rendering/gosmore";
-
-  buildInputs = [
-    libxml2
-    gtk2
-    curl
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  prePatch = ''
-    sed -e '/curl.types.h/d' -i *.{c,h,hpp,cpp}
-    sed -e "24i #include <ctime>" -e "s/data/dat/g" -i jni/libgosm.cpp
-  '';
-
-  patches = [ ./pointer_int_comparison.patch ];
-  patchFlags = [
-    "-p1"
-    "--binary"
-  ]; # patch has dos style eol
-
-  meta = {
-    description = "Open Street Map viewer";
-    mainProgram = "gosmore";
-    homepage = "https://sourceforge.net/projects/gosmore/";
-    maintainers = with lib.maintainers; [
-      raskin
-    ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.bsd2;
-  };
-})
diff --git a/pkgs/by-name/go/gosmore/pointer_int_comparison.patch b/pkgs/by-name/go/gosmore/pointer_int_comparison.patch
deleted file mode 100644
index 4a715b6d8591..000000000000
--- a/pkgs/by-name/go/gosmore/pointer_int_comparison.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- blah_/jni/gosmore.cpp	1970-01-01 01:00:01.000000000 +0100
-+++ /dev/stdin	2018-03-18 00:21:08.474217132 +0100
-@@ -1273,7 +1273,7 @@
-       if (deg[i] < -180 || deg[i] > 180) break;
-       if (i == 0 && (strncasecmp (t, "lat", 3) == 0 ||
-                      strncasecmp (t, "lon", 3) == 0)) { // lat=-25.7 lon=28.2
--        for (t += 3; t != '\0' && !isalnum (*t); t++) {}
-+        for (t += 3; *t != '\0' && !isalnum (*t); t++) {}
-       }
-       if (i == 1) { // Success !
-         //printf ("%lf %lf %u\n", deg[lonFirst ? 1 : 0], deg[lonFirst ? 0 : 1],
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97f23ba8426a..fcc441502eec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -995,6 +995,7 @@ mapAliases {
   goocanvas2 = warnAlias "'goocanvas2' has been renamed to goocanvas_2" goocanvas_2; # Added 2026-01-17
   goocanvas3 = warnAlias "'goocanvas3' has been renamed to goocanvas_3" goocanvas_3; # Added 2026-01-17
   goocanvas = warnAlias "'goocanvas' has been renamed to goocanvas_1" goocanvas_1; # Added 2026-01-17
+  gosmore = throw "'gosmore' has been removed as it was unmaintained and relied on gtk2"; # Added 2026-07-26
   gphotos-sync = throw "'gphotos-sync' has been removed, as it was archived upstream due to API changes that ceased its functions"; # Added 2025-11-06
   gprbuild-boot = throw "'gprbuild-boot' has been renamed to/replaced by 'gnatPackages.gprbuild-boot'"; # Converted to throw 2025-10-27
   gpredict-unstable = throw "'gpredict-unstable' has been removed, as it was behind 'gpredict'"; # Added 2026-04-29
