From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] various: switch to opencore-amr from amr{n,w}b
Date: Thu, 19 Nov 2026 12:29:35 +0000
Message-ID: <590411.patch.28c1fcc09d0f@nixpkgs.nixlore.dev>
In-Reply-To: <590411@nixpkgs.nixlore.dev>
References: <590411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590411/commits/28c1fcc09d0ff7ec9448a0af7e20c01dd3a5fbe1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mplayer/package.nix | 6 ++----
 pkgs/by-name/so/sox/package.nix     | 8 +++-----
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mp/mplayer/package.nix b/pkgs/by-name/mp/mplayer/package.nix
index 03c5481b179e..4af470447144 100644
--- a/pkgs/by-name/mp/mplayer/package.nix
+++ b/pkgs/by-name/mp/mplayer/package.nix
@@ -39,8 +39,7 @@
   bluraySupport ? config.mplayer.bluraySupport or true,
   libbluray,
   amrSupport ? config.mplayer.amrSupport or false,
-  amrnb,
-  amrwb,
+  opencore-amr,
   cacaSupport ? config.mplayer.cacaSupport or true,
   libcaca,
   lameSupport ? config.mplayer.lameSupport or true,
@@ -167,8 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional cddaSupport cdparanoia
   ++ lib.optional jackaudioSupport libjack2
   ++ lib.optionals amrSupport [
-    amrnb
-    amrwb
+    opencore-amr
   ]
   ++ lib.optional x264Support x264
   ++ lib.optional pulseSupport libpulseaudio
diff --git a/pkgs/by-name/so/sox/package.nix b/pkgs/by-name/so/sox/package.nix
index b85d62ad34a2..8bc47d3dafac 100644
--- a/pkgs/by-name/so/sox/package.nix
+++ b/pkgs/by-name/so/sox/package.nix
@@ -27,10 +27,9 @@
   libsndfile,
   enableWavpack ? true,
   wavpack,
-  # amrnb and amrwb are unfree, disabled by default
+  # Early versions where unfree so it was disabled
   enableAMR ? false,
-  amrnb,
-  amrwb,
+  opencore-amr,
   enableLibpulseaudio ?
     stdenv.hostPlatform.isLinux && lib.meta.availableOn stdenv.hostPlatform libpulseaudio,
   libpulseaudio,
@@ -76,8 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional enableLibsndfile libsndfile
     ++ lib.optional enableWavpack wavpack
     ++ lib.optionals enableAMR [
-      amrnb
-      amrwb
+      opencore-amr
     ]
     ++ lib.optional enableLibpulseaudio libpulseaudio;
 
