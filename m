From: "ilyusha" <github@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: use libayatana-appindicator and expose it at runtime
Date: Thu, 06 Aug 2026 12:30:17 +0000
Message-ID: <549863.patch.cc54817d0468@nixpkgs.nixlore.dev>
In-Reply-To: <549863@nixpkgs.nixlore.dev>
References: <549863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549863/commits/cc54817d0468fd64ea8b3b3df91e207cee21fdb4
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 11.1.1 the tray is created through SDL3 (SDL_CreateTray) rather
than pygobject, and SDL loads the indicator library at runtime with
dlopen() by soname. A buildInputs entry alone does not make it
reachable, so with the tray enabled tauon aborts on startup:

    RuntimeError: SDL_CreateTray failed: Could not load AppIndicator libraries

SDL tries libayatana-appindicator3.so.1 before libappindicator3.so.1,
and upstream's CI builds against libayatana-appindicator3-dev. The
existing libappindicator dependency predates the SDL migration and was
only reachable through GI_TYPELIB_PATH, which the tray no longer uses.

Switch to libayatana-appindicator and put it on the wrapper's
LD_LIBRARY_PATH.

gtk3 is deliberately not added: SDL dlopens libgtk-3.so.0 as well, but
SDL_CreateTray calls init_appindicator() before SDL_Gtk_EnterContext(),
and the indicator library already brings gtk3 in through its RPATH.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ta/tauon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 39975a05faba..f9c7d4d25e8d 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -10,7 +10,7 @@
   flac,
   game-music-emu,
   gtk3,
-  libappindicator,
+  libayatana-appindicator,
   libnotify,
   libopenmpt,
   librsvg,
@@ -93,7 +93,6 @@ python3Packages.buildPythonApplication {
     flac
     game-music-emu
     gtk3
-    libappindicator
     libnotify
     libopenmpt
     librsvg
@@ -141,6 +140,7 @@ python3Packages.buildPythonApplication {
       lib.makeLibraryPath (
         [
           game-music-emu
+          libayatana-appindicator
           libopenmpt
           pulseaudio
         ]
