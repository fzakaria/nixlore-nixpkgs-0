From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] direwolf: fix dependencies
Date: Wed, 28 Jan 2026 21:10:46 +0000
Message-ID: <484861.patch.54e4ef56f9f7@nixpkgs.nixlore.dev>
In-Reply-To: <484861@nixpkgs.nixlore.dev>
References: <484861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484861/commits/54e4ef56f9f7aaf2b90aee07e911d4d4f1f21fb1
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there were some missing / incorrectly flagged dependencies
---
 pkgs/by-name/di/direwolf/package.nix | 45 ++++++++++++++++++----------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
index 9be36e7f3b19..88db1e1e6a79 100644
--- a/pkgs/by-name/di/direwolf/package.nix
+++ b/pkgs/by-name/di/direwolf/package.nix
@@ -5,14 +5,21 @@
   fetchpatch,
   cmake,
   alsa-lib,
+  avahi,
   gpsd,
   gpsdSupport ? false,
   hamlib_4,
   hamlib ? hamlib_4,
   hamlibSupport ? true,
+  hidapi,
+  libcap,
+  libgpiod,
+  libusb1,
   perl,
+  pkg-config,
   portaudio,
   python3,
+  sndio,
   espeak,
   udev,
   udevCheckHook,
@@ -32,26 +39,32 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CCJr3l4RxYZLrdCRwio64EzpDyErlV9JDOXD6TH8p9o=";
   };
 
+  strictDeps = true;
   nativeBuildInputs = [
     cmake
+    pkg-config
     udevCheckHook
   ];
-
-  strictDeps = true;
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      udev
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ portaudio ]
-    ++ lib.optionals gpsdSupport [ gpsd ]
-    ++ lib.optionals hamlibSupport [ hamlib ]
-    ++ lib.optionals extraScripts [
-      python3
-      perl
-      espeak
-    ];
+  buildInputs = [
+    hidapi
+    libusb1
+    portaudio
+    sndio
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    avahi
+    udev
+    libcap
+    libgpiod
+  ]
+  ++ lib.optionals gpsdSupport [ gpsd ]
+  ++ lib.optionals hamlibSupport [ hamlib ]
+  ++ lib.optionals extraScripts [
+    python3
+    perl
+    espeak
+  ];
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   preConfigure = lib.optionals (!extraScripts) ''
