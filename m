From: "pcressant" <patrick.cressant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: add libpulseaudio to runtimeDependencies
Date: Sun, 11 Oct 2026 04:33:52 +0000
Message-ID: <572687.patch.4763c6931af6@nixpkgs.nixlore.dev>
In-Reply-To: <572687@nixpkgs.nixlore.dev>
References: <572687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572687/commits/4763c6931af6a9cdfd0d78089a7497a5fd2d340d
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium dlopen()s libpulse.so.0. It was missing from the RUNPATH, so audio fell back to ALSA and accessibility signal sounds were silent on systems without ALSA routing to the sound server.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/applications/editors/vscode/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 67a664fce5c4..e6944ef0af41 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -31,6 +31,7 @@
   fontconfig,
   imagemagick,
   libdbusmenu,
+  libpulseaudio,
   glib,
   wayland,
   libglvnd,
@@ -288,6 +289,9 @@ stdenv.mkDerivation (
       libdbusmenu
       wayland
       libsecret
+      # dlopen()ed by Chromium; without it audio falls back to ALSA and
+      # accessibility signal sounds stay silent on PipeWire/PulseAudio setups
+      libpulseaudio
     ];
 
     nativeBuildInputs = [
