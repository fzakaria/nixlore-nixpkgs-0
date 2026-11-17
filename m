From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sox: drop and alias to sox_ng
Date: Tue, 17 Nov 2026 06:30:13 +0000
Message-ID: <589350.patch.1c788a03ccd7@nixpkgs.nixlore.dev>
In-Reply-To: <589350@nixpkgs.nixlore.dev>
References: <589350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589350/commits/1c788a03ccd7df6bdcfbde65b290edb8357d098b
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-musl-rewind-pipe-workaround.patch    | 24 -----
 pkgs/by-name/so/sox/package.nix               | 93 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/so/sox/0001-musl-rewind-pipe-workaround.patch
 delete mode 100644 pkgs/by-name/so/sox/package.nix

diff --git a/pkgs/by-name/so/sox/0001-musl-rewind-pipe-workaround.patch b/pkgs/by-name/so/sox/0001-musl-rewind-pipe-workaround.patch
deleted file mode 100644
index 6aacbcc65bcb..000000000000
--- a/pkgs/by-name/so/sox/0001-musl-rewind-pipe-workaround.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From e7446c9bcb47674c9d0ee3b5bab129e9b86eb1c9 Mon Sep 17 00:00:00 2001
-From: Walter Franzini <walter.franzini@gmail.com>
-Date: Fri, 7 Jun 2019 17:57:11 +0200
-Subject: [PATCH] musl does not support rewind pipe, make it build anyway
-
----
- src/formats.c | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/src/formats.c b/src/formats.c
-index f3efe764..477bf451 100644
---- a/src/formats.c
-+++ b/src/formats.c
-@@ -424,7 +424,6 @@ static void UNUSED rewind_pipe(FILE * fp)
-   /* To fix this #error, either simply remove the #error line and live without
-    * file-type detection with pipes, or add support for your compiler in the
-    * lines above.  Test with cat monkey.wav | ./sox --info - */
--  #error FIX NEEDED HERE
-   #define NO_REWIND_PIPE
-   (void)fp;
- #endif
--- 
-2.19.2
-
diff --git a/pkgs/by-name/so/sox/package.nix b/pkgs/by-name/so/sox/package.nix
deleted file mode 100644
index b85d62ad34a2..000000000000
--- a/pkgs/by-name/so/sox/package.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  autoconf-archive,
-  pkg-config,
-  enableAlsa ? true,
-  alsa-lib,
-  enableLibao ? true,
-  libao,
-  enableLame ? config.sox.enableLame or false,
-  lame,
-  enableLibmad ? true,
-  libmad,
-  enableLibogg ? true,
-  libogg,
-  libvorbis,
-  enableOpusfile ? true,
-  opusfile,
-  enableFLAC ? true,
-  flac,
-  enablePNG ? true,
-  libpng,
-  enableLibsndfile ? true,
-  libsndfile,
-  enableWavpack ? true,
-  wavpack,
-  # amrnb and amrwb are unfree, disabled by default
-  enableAMR ? false,
-  amrnb,
-  amrwb,
-  enableLibpulseaudio ?
-    stdenv.hostPlatform.isLinux && lib.meta.availableOn stdenv.hostPlatform libpulseaudio,
-  libpulseaudio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sox";
-  version = "14.4.2-unstable-2021-05-09";
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/sox/code";
-    rev = "42b3557e13e0fe01a83465b672d89faddbe65f49";
-    hash = "sha256-9cpOwio69GvzVeDq79BSmJgds9WU5kA/KUlAkHcpN5c=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-    "man"
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    pkg-config
-  ];
-
-  patches = [ ./0001-musl-rewind-pipe-workaround.patch ];
-
-  buildInputs =
-    lib.optional (enableAlsa && stdenv.hostPlatform.isLinux) alsa-lib
-    ++ lib.optional enableLibao libao
-    ++ lib.optional enableLame lame
-    ++ lib.optional enableLibmad libmad
-    ++ lib.optionals enableLibogg [
-      libogg
-      libvorbis
-    ]
-    ++ lib.optional enableOpusfile opusfile
-    ++ lib.optional enableFLAC flac
-    ++ lib.optional enablePNG libpng
-    ++ lib.optional enableLibsndfile libsndfile
-    ++ lib.optional enableWavpack wavpack
-    ++ lib.optionals enableAMR [
-      amrnb
-      amrwb
-    ]
-    ++ lib.optional enableLibpulseaudio libpulseaudio;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Sample Rate Converter for audio";
-    homepage = "https://sox.sourceforge.net/";
-    maintainers = [ ];
-    license = if enableAMR then lib.licenses.unfree else lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 91a556381151..c36c04768dca 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2579,6 +2579,7 @@ mapAliases {
   sourceHanSerifPackages.traditional-chinese = throw "'sourceHanSerifPackages.traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
   sourceHighlight = warnAlias "'sourceHighlight' has been renamed to/replaced by 'source-highlight'" source-highlight; # Added 2026-10-14
   sourcehut = throw "'sourcehut.*' has been removed due to being broken and unmaintained"; # Added 2025-06-15
+  sox = sox_ng; # Added 2026-11-17
   SP800-90B_EntropyAssessment = throw "'SP800-90B_EntropyAssessment' has been renamed to/replaced by 'sp800-90b-entropyassessment'"; # Converted to throw 2025-10-27
   space-orbit = throw "'space-orbit' has been removed because it is unmaintained; Debian upstream stopped tracking it in 2011."; # Added 2025-06-08
   space-station-14-launcher = warnAlias "'space-station-14-launcher' has been renamed to 'ss14-launcher'" ss14-launcher; # Added 2026-10-21
