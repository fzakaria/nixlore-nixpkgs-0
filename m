From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pioneers: 15.6 -> 15.7-unstable-2021-07-07, add darwin support
Date: Mon, 07 Sep 2026 16:17:33 +0000
Message-ID: <560932.patch.8a7d7990aeb2@nixpkgs.nixlore.dev>
In-Reply-To: <560932@nixpkgs.nixlore.dev>
References: <560932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560932/commits/8a7d7990aeb2df3f583091bd74b5772790abc5af
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- track svn trunk at r2340 (no tags, no releases since 2021)
- add __structuredAttrs, strictDeps, longDescription, changelog
- fix build with autoreconfHook, gob2 and darwin bundle
- enable avahi, sound and notification support

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/pi/pioneers/package.nix | 95 +++++++++++++++++++++++-----
 1 file changed, 80 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pi/pioneers/package.nix b/pkgs/by-name/pi/pioneers/package.nix
index a9ed20fc8799..8325704b4b9a 100644
--- a/pkgs/by-name/pi/pioneers/package.nix
+++ b/pkgs/by-name/pi/pioneers/package.nix
@@ -1,39 +1,104 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  pkg-config,
+  fetchsvn,
+  autoreconfHook,
+  desktopToDarwinBundle,
+  gob2,
   intltool,
   itstool,
+  libcanberra,
+  avahi,
   gtk3,
+  libnotify,
+  librsvg,
   libxml2,
+  pkg-config,
+  gnome,
+  wrapGAppsHook3,
+  yelp-tools,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "pioneers";
-  version = "15.6";
+  # No releases since 2021-07-07; track trunk HEAD at r2340 (latest) – SVN has no tags.
+  version = "15.7-unstable-2021-07-07";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/pio/pioneers-${finalAttrs.version}.tar.gz";
-    sha256 = "07b3xdd81n8ybsb4fzc5lx0813y9crzp1hj69khncf4faj48sdcs";
+  src = fetchsvn {
+    url = "https://svn.code.sf.net/p/pio/code/trunk/pioneers";
+    rev = "2340";
+    hash = "sha256-cggyPPza4QVbe9p68LdYHslTi3y9BMq6vDdsOW/u+X4=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Use merged gdk-pixbuf cache that includes librsvg's SVG loader (.dylib on darwin).
+  # findGdkPixbufLoaders would otherwise pick the longest existing cache (librsvg's
+  # alone or gdk-pixbuf's alone), missing the other set.
+  GDK_PIXBUF_MODULE_FILE = lib.optionalString stdenv.hostPlatform.isDarwin "${
+    gnome._gdkPixbufCacheBuilder_DO_NOT_USE
+      { extraLoaders = [ librsvg ]; }
+  }";
+
   nativeBuildInputs = [
-    pkg-config
+    autoreconfHook
+    gob2
     intltool
     itstool
-  ];
+    libxml2.bin
+    # configure probes rsvg-convert with AC_PATH_PROG;
+    librsvg
+    pkg-config
+    wrapGAppsHook3
+    yelp-tools
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
   buildInputs = [
+    avahi
     gtk3
-    libxml2
+    libcanberra
+    libnotify
+    librsvg
+  ];
+
+  configureFlags = [
+    "--enable-help"
+    "--with-avahi"
+    "--with-gtk"
+    "--with-notify"
+    "--with-sound"
   ];
 
+  enableParallelBuilding = true;
+
+  # Upstream puts a GNU ld option in AM_CFLAGS. Nix already performs the
+  # equivalent dead-library elimination and Darwin's linker rejects it.
+  makeFlags = [ "GOB2=${lib.getExe gob2}" ] ++ lib.optional stdenv.hostPlatform.isDarwin "AM_CFLAGS=";
+
+  # librsvg's gdk-pixbuf loader is a .dylib with @rpath/librsvg-2.2.dylib; on darwin
+  # the loader's rpath is empty, so DYLD must be set for dlopen to find it.
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for prog in $out/bin/*; do
+      wrapProgram "$prog" \
+        --prefix DYLD_LIBRARY_PATH : ${lib.getLib librsvg}/lib \
+        --prefix DYLD_FALLBACK_LIBRARY_PATH : ${lib.getLib librsvg}/lib
+    done
+  '';
+
   meta = {
-    description = "Addicting game based on The Settlers of Catan";
-    homepage = "https://pio.sourceforge.net/"; # https does not work
+    description = "Multiplayer strategy game inspired by The Settlers of Catan";
+    longDescription = ''
+      Pioneers is a faithful implementation of The Settlers of Catan board
+      game, supporting local and network multiplayer with GTK and Avahi
+      discovery.
+    '';
+    homepage = "https://pio.sourceforge.net/";
+    changelog = "https://sourceforge.net/p/pio/code/commit_browser";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.unix;
+    mainProgram = "pioneers";
   };
-})
+}
