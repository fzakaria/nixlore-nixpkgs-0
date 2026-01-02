From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audio-recorder: drop
Date: Fri, 02 Jan 2026 06:52:43 +0000
Message-ID: <476146.patch.aa2c38c7867f@nixpkgs.nixlore.dev>
In-Reply-To: <476146@nixpkgs.nixlore.dev>
References: <476146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476146/commits/aa2c38c7867fe37bd2cfd897e6c89c0838c93f07
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audio-recorder/package.nix | 71 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 71 deletions(-)
 delete mode 100644 pkgs/by-name/au/audio-recorder/package.nix

diff --git a/pkgs/by-name/au/audio-recorder/package.nix b/pkgs/by-name/au/audio-recorder/package.nix
deleted file mode 100644
index ae7e4da5e294..000000000000
--- a/pkgs/by-name/au/audio-recorder/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  intltool,
-  glib,
-  dbus,
-  gtk3,
-  libappindicator-gtk3,
-  gst_all_1,
-  librsvg,
-  wrapGAppsHook3,
-  pulseaudioSupport ? true,
-  libpulseaudio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "audio-recorder";
-  version = "3.3.4";
-
-  src = fetchurl {
-    name = "audio-recorder-${finalAttrs.version}.tar.gz";
-    url = "https://launchpad.net/~audio-recorder/+archive/ubuntu/ppa/+files/audio-recorder_${finalAttrs.version}%7Ejammy.tar.gz";
-    hash = "sha256-RQ8zAT98EdVgdHENX0WDDYGvu7XjoB7f2FPv2JYJqug=";
-  };
-
-  # https://bugs.launchpad.net/audio-recorder/+bug/1784622
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    dbus
-    gtk3
-    librsvg
-    libappindicator-gtk3
-  ]
-  ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-    gst-libav
-  ])
-  ++ lib.optional pulseaudioSupport libpulseaudio;
-
-  meta = {
-    description = "Audio recorder for GNOME and Unity Desktops";
-    mainProgram = "audio-recorder";
-    longDescription = ''
-      This program allows you to record your favourite music or audio to a file.
-      It can record audio from your system soundcard, microphones, browsers and
-      webcams. Put simply; if it plays out of your loudspeakers you can record it.
-      This program has a timer that can start, stop or pause recording on certain
-      conditions such as audio level, file size and clock time. This recorder can
-      automatically record your Skype calls. It supports several audio (output)
-      formats such as OGG audio, Flac, MP3 and WAV.
-    '';
-    homepage = "https://launchpad.net/~audio-recorder";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.msteen ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 072d1442da8f..550ab13333af 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -320,6 +320,7 @@ mapAliases {
   asterisk_18 = throw "asterisk_18: Asterisk 18 is end of life and has been removed"; # Added 2025-10-19
   atlassian-cli = appfire-cli; # Added 2025-09-29
   ats = throw "'ats' has been removed as it is unmaintained for 10 years and broken"; # Added 2025-05-17
+  audio-recorder = throw "'audio-recorder' has been removed, as it is unmaintained upstream and broken. Consider using 'gnome-sound-recorder' or 'reco' instead"; # Added 2026-01-02
   august = throw "'august' has been removed, as it has been unmaintained since august 2023"; # Added 2025-12-25
   AusweisApp2 = throw "'AusweisApp2' has been renamed to/replaced by 'ausweisapp'"; # Converted to throw 2025-10-27
   autoconf213 = throw "'autoconf213' has been removed in favor of 'autoconf'"; # Added 2025-07-21
