From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sway-audio-idle-inhibit: cleanup
Date: Sun, 11 Jan 2026 07:31:42 +0000
Message-ID: <478949.patch.90de5eb4eec0@nixpkgs.nixlore.dev>
In-Reply-To: <478949@nixpkgs.nixlore.dev>
References: <478949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478949/commits/90de5eb4eec0007cb3b74061e4fae3dad38324b7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/sway-audio-idle-inhibit/package.nix    | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
index 63bd0529ed38..1204a5c407e7 100644
--- a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
+++ b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
@@ -1,13 +1,15 @@
 {
-  stdenv,
-  lib,
   fetchFromGitHub,
+  lib,
+  libpulseaudio,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
-  libpulseaudio,
-  systemd,
+  stdenv,
+  systemdMinimal,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "sway-audio-idle-inhibit";
   version = "0.2.0";
@@ -15,10 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwayAudioIdleInhibit";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AIK/2CPXWie72quzCcofZMQ7OVsggNm2Cq9PBJXKyhw=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -27,11 +31,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libpulseaudio
-    systemd
+    systemdMinimal
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Prevents swayidle from sleeping while any application is outputting or receiving audio";
+    description = "Prevent swayidle/hypridle from sleeping";
+    longDescription = ''
+      SwayAudioIdleInhibit prevents swayidle/hypridle from sleeping
+      while any application is outputting or receiving audio.
+
+      This requires systemd/elogind inhibit support and only works for
+      Pulseaudio/Pipewire Pulse.
+    '';
     homepage = "https://github.com/ErikReider/SwayAudioIdleInhibit";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
