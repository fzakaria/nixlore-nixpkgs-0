From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zxtune: make overrideable via config
Date: Sat, 03 Oct 2026 21:11:29 +0000
Message-ID: <569966.patch.b3cb0c069031@nixpkgs.nixlore.dev>
In-Reply-To: <569966@nixpkgs.nixlore.dev>
References: <569966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569966/commits/b3cb0c06903149bec6c5e59e9558825091067127
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxtune/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/zx/zxtune/package.nix b/pkgs/by-name/zx/zxtune/package.nix
index ad701c518a8c..a7a13cd6953b 100644
--- a/pkgs/by-name/zx/zxtune/package.nix
+++ b/pkgs/by-name/zx/zxtune/package.nix
@@ -1,30 +1,31 @@
 {
   lib,
   stdenv,
+  config,
   fetchFromBitbucket,
   dos2unix,
   gitUpdater,
   boost,
   zlib,
   # File backends (for decoding and encoding)
-  withMp3 ? true,
+  withMp3 ? config.zxtune.withMp3 or true,
   lame,
-  withOgg ? true,
+  withOgg ? config.zxtune.withOgg or true,
   libvorbis,
-  withFlac ? true,
+  withFlac ? config.zxtune.withFlac or true,
   flac,
   # Audio backends (for playback)
-  withOpenal ? false,
+  withOpenal ? config.zxtune.withOpenal or false,
   openal,
-  withSDL ? false,
+  withSDL ? config.zxtune.withSDL or false,
   SDL,
-  withOss ? false,
-  withAlsa ? stdenv.hostPlatform.isLinux,
+  withOss ? config.zxtune.withOss or false,
+  withAlsa ? config.zxtune.withAlsa or stdenv.hostPlatform.isLinux,
   alsa-lib,
-  withPulse ? stdenv.hostPlatform.isLinux,
+  withPulse ? config.zxtune.withPulse or stdenv.hostPlatform.isLinux,
   libpulseaudio,
   # GUI audio player
-  withQt ? true,
+  withQt ? config.zxtune.withQt or true,
   qt5,
   zip,
   makeDesktopItem,
