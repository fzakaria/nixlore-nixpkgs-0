From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] soundtracker: drop
Date: Tue, 11 Aug 2026 03:02:34 +0000
Message-ID: <551334.patch.1e2df15f82c4@nixpkgs.nixlore.dev>
In-Reply-To: <551334@nixpkgs.nixlore.dev>
References: <551334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551334/commits/1e2df15f82c4f07ea9f1786865763a38f8e1c281
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soundtracker relied on GTK2 libraries, meanwhile the GTK3 port is stale
at 2019.
---
 pkgs/by-name/so/soundtracker/package.nix | 104 -----------------------
 pkgs/top-level/aliases.nix               |   1 +
 2 files changed, 1 insertion(+), 104 deletions(-)
 delete mode 100644 pkgs/by-name/so/soundtracker/package.nix

diff --git a/pkgs/by-name/so/soundtracker/package.nix b/pkgs/by-name/so/soundtracker/package.nix
deleted file mode 100644
index 8fb4b6820388..000000000000
--- a/pkgs/by-name/so/soundtracker/package.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  pkg-config,
-  autoreconfHook,
-  gtk2,
-  alsa-lib,
-  SDL,
-  jack2,
-  audiofile,
-  goocanvas_1, # graphical envelope editing
-  libxml2,
-  libsndfile,
-  libpulseaudio,
-  glib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "soundtracker";
-  version = "1.0.5.1";
-
-  src = fetchzip {
-    # Past releases get moved to the "old releases" directory.
-    # Only the latest release is at the top level.
-    # Nonetheless, only the name of the file seems to affect which file is
-    # downloaded, so this path should be fine both for old and current releases.
-    url = "mirror://sourceforge/soundtracker/soundtracker-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pvBCPPu8jBq9CFbSlKewEI+3t092zmtq+pbNLeJWU/8=";
-  };
-
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace-fail 'AM_PATH_XML2(2.6.0, [], AC_MSG_ERROR(Fatal error: Need libxml2 >= 2.6.0))' \
-          'PKG_CHECK_MODULES([XML], [libxml-2.0 >= 2.6.0])' \
-      --replace-fail 'XML_CPPFLAGS' 'XML_CFLAGS'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Darwin binutils don't support D option for ar
-    # ALSA macros are missing on Darwin, causing error
-    substituteInPlace configure.ac \
-      --replace ARFLAGS=crD ARFLAGS=cru \
-      --replace AM_PATH_ALSA '#AM_PATH_ALSA'
-    # Avoid X11-specific workaround code on more than just Windows
-    substituteInPlace app/keys.c \
-      --replace '!defined(_WIN32)' '!defined(_WIN32) && !defined(__APPLE__)'
-    # "The application with bundle ID (null) is running setugid(), which is not allowed."
-    sed -i -e '/seteuid/d' -e '/setegid/d' app/main.c
-  '';
-
-  configureFlags = [
-    "--with-graphics-backend=gdk"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--disable-alsa"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
-
-  enableParallelBuilding = true;
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    SDL # AM_PATH_SDL
-    glib # glib-genmarshal
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib # AM_PATH_ALSA
-  ];
-
-  buildInputs = [
-    gtk2
-    SDL # found by AM_PATH_SDL
-    jack2
-    audiofile
-    goocanvas_1
-    libxml2 # found by PKG_CHECK_MODULES
-    libsndfile
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib # found by AM_PATH_ALSA
-    libpulseaudio # found by PKG_CHECK_MODULES
-  ];
-
-  meta = {
-    description = "Music tracking tool similar in design to the DOS program FastTracker and the Amiga legend ProTracker";
-    longDescription = ''
-      SoundTracker is a pattern-oriented music editor (similar to the DOS
-      program 'FastTracker'). Samples are lined up on tracks and patterns
-      which are then arranged to a song. Supported module formats are XM and
-      MOD; the player code is the one from OpenCP. A basic sample recorder
-      and editor is also included.
-    '';
-    homepage = "http://www.soundtracker.org/";
-    downloadPage = "https://sourceforge.net/projects/soundtracker/files/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ fgaz ];
-    platforms = lib.platforms.all;
-    hydraPlatforms = lib.platforms.linux; # sdl-config times out on darwin
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ad76492d72d1..b5d36504f71b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2231,6 +2231,7 @@ mapAliases {
   soundkonverter = throw "'soundkonverter' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   soundmodem = throw "'soundmodem' was removed due to lack of maintenance and relying on gtk2"; # Added 2025-12-02
   soundOfSorting = throw "'soundOfSorting' has been renamed to/replaced by 'sound-of-sorting'"; # Converted to throw 2025-10-27
+  soundtracker = throw "'soundtracker' has been removed, as it relies on gtk2 libraries"; # Added 2026-08-11
   source-han-sans-japanese = throw "'source-han-sans-japanese' has been renamed to/replaced by 'source-han-sans'"; # Converted to throw 2025-10-27
   source-han-sans-korean = throw "'source-han-sans-korean' has been renamed to/replaced by 'source-han-sans'"; # Converted to throw 2025-10-27
   source-han-sans-simplified-chinese = throw "'source-han-sans-simplified-chinese' has been renamed to/replaced by 'source-han-sans'"; # Converted to throw 2025-10-27
