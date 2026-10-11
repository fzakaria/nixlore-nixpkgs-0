From: "heki" <186204649+ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wine: use makeBinaryWrapper, so bin/wine stays an ELF file
Date: Sun, 11 Oct 2026 10:35:41 +0000
Message-ID: <572765.patch.a2a469b21e57@nixpkgs.nixlore.dev>
In-Reply-To: <572765@nixpkgs.nixlore.dev>
References: <572765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572765/commits/a2a469b21e57c73bdfbddfa3d69efdef6c942c54
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The *Full variants (gstreamerSupport) move bin/wine to bin/.wine and
put a makeWrapper script in its place. In a 64-bit prefix, winetricks
detects the WoW64 style by comparing the architecture in the ELF header
of `wine` with the one of `wineserver`. It finds no architecture in the
script, and with wineWow64Packages.full every verb fails before it runs:

  warning: Unknown file arch of /nix/store/...-wine-wow64-11.0/bin/wine.
  warning: WoW64 type could not be detected.
  warning: wine cmd.exe /c echo '%AppData%' returned empty string, error message ""

makeBinaryWrapper takes the same flags, and the wrapper it makes is an
executable binary (an ELF file on Linux), so winetricks detects the
WoW64 style again, with no change to winetricks itself.

Fixes #338367

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/applications/emulators/wine/base.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 776dceef6050..2e22b5077888 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -14,7 +14,7 @@
   flex,
   fontforge,
   gettext,
-  makeWrapper,
+  makeBinaryWrapper,
   pkg-config,
   nixosTests,
   pnameSuffix ? "",
@@ -144,7 +144,7 @@ stdenv.mkDerivation (
         bison
         flex
         fontforge
-        makeWrapper
+        makeBinaryWrapper
         pkg-config
       ]
       ++ lib.optional gettextSupport gettext
@@ -331,14 +331,16 @@ stdenv.mkDerivation (
         # of the 32-bit and 64-bit binaries must differ only by the presence of "64" at the
         # end, due to the logic Wine uses to find the other binary (see get_alternate_loader
         # in dlls/kernel32/process.c). Therefore we do not use wrapProgram which would move
-        # the binaries to ".wine-wrapped" and ".wine64-wrapped", but use makeWrapper directly,
-        # and move the binaries to ".wine" and ".wine64".
+        # the binaries to ".wine-wrapped" and ".wine64-wrapped", but use makeBinaryWrapper
+        # directly, and move the binaries to ".wine" and ".wine64". A binary wrapper keeps
+        # bin/wine an ELF file, whose header winetricks reads to detect the WoW64 style:
+        # https://github.com/NixOS/nixpkgs/issues/338367
         for i in wine wine64 ; do
           prog="$out/bin/$i"
           if [ -e "$prog" ]; then
             hidden="$(dirname "$prog")/.$(basename "$prog")"
             mv "$prog" "$hidden"
-            makeWrapper "$hidden" "$prog" \
+            makeBinaryWrapper "$hidden" "$prog" \
               ${lib.optionalString (lib.versionAtLeast version "10.1") "--inherit-argv0"} \
               --set WINELOADER "$hidden" \
               --prefix GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"
