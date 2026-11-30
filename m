From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] telegram-desktop.tg_owt: 0-unstable-2026-11-11 -> 0-unstable-2026-12-01
Date: Mon, 30 Nov 2026 02:27:40 +0000
Message-ID: <595331.patch.489b28d08560@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/489b28d08560d5802ad53425bbab0d01701a57dc
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/desktop-app/tg_owt/compare/c309069c2e70e2e149d600f72e86c37bb1f8b492...a9aea5d1b0bb02a9646941906d671186e9b8bace

Assisted-by: Codex (GPT-6.2-Sol)
---
 .../telegram-desktop/tg-owt-opus-dred.patch    | 18 ++++++++++++++++++
 .../telegram/telegram-desktop/tg_owt.nix       | 16 ++++++++++------
 2 files changed, 28 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg-owt-opus-dred.patch

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg-owt-opus-dred.patch b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg-owt-opus-dred.patch
new file mode 100644
index 000000000000..41fdcd598fb7
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg-owt-opus-dred.patch
@@ -0,0 +1,18 @@
+--- a/src/modules/audio_coding/codecs/opus/opus_interface.cc
++++ b/src/modules/audio_coding/codecs/opus/opus_interface.cc
+@@ -216,11 +216,12 @@
+ }
+
+ int16_t WebRtcOpus_SetDredDuration(OpusEncInst* inst, int32_t duration_10ms) {
+-  if (inst) {
+-    return ENCODER_CTL(inst, OPUS_SET_DRED_DURATION(duration_10ms));
+-  } else {
++  if (!inst) {
+     return -1;
+   }
++  const auto result = ENCODER_CTL(inst, OPUS_SET_DRED_DURATION(duration_10ms));
++  // A libopus build without DRED is already in the disabled state.
++  return (duration_10ms == 0 && result == OPUS_UNIMPLEMENTED) ? 0 : result;
+ }
+
+ int16_t WebRtcOpus_SetMaxPlaybackRate(OpusEncInst* inst, int32_t frequency_hz) {
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index c1b7fb3d1a6c..8e36ad941373 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -11,7 +11,6 @@
   libopus,
   ffmpeg,
   openh264,
-  crc32c,
   libvpx,
   libx11,
   libxtst,
@@ -33,16 +32,20 @@
 
 stdenv.mkDerivation {
   pname = "tg_owt";
-  version = "0-unstable-2026-11-11";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "desktop-app";
     repo = "tg_owt";
-    rev = "c309069c2e70e2e149d600f72e86c37bb1f8b492";
-    hash = "sha256-uh0H9HVUuS8Lu1KQWgqSXEdcU2Rzs6beByJ14A7nOEg=";
+    rev = "a9aea5d1b0bb02a9646941906d671186e9b8bace";
+    hash = "sha256-qbwgGaLuwSod72XH61xwUQGYfmP9jiqtjznGACQl71g=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    ./tg-owt-opus-dred.patch
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace src/modules/desktop_capture/linux/wayland/egl_dmabuf.cc \
       --replace-fail '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
@@ -69,7 +72,6 @@ stdenv.mkDerivation {
     libopus
     ffmpeg
     openh264
-    crc32c
     libvpx
     abseil-cpp
   ]
@@ -92,7 +94,9 @@ stdenv.mkDerivation {
     apple-sdk_15
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater {
+    branch = "calls-engine";
+  };
 
   meta = {
     description = "Fork of Google's webrtc library for telegram-desktop";
