From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: enable PipeWire audio driver on Linux
Date: Sat, 17 Oct 2026 17:49:27 +0000
Message-ID: <575336.patch.36887800e8c4@nixpkgs.nixlore.dev>
In-Reply-To: <575336@nixpkgs.nixlore.dev>
References: <575336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575336/commits/36887800e8c48277d10fde4e8ed67961707b6354
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mu/musescore/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index a1ec8ef88c0e..f11621560fce 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -26,6 +26,7 @@
   libsndfile,
   libvorbis,
   mnxdom,
+  pipewire,
   portaudio,
   portmidi,
   pugixml,
@@ -64,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "MUSE_MODULE_DIAGNOSTICS_CRASHPAD_CLIENT" false)
     # Don't build unit tests unless we are going to run them.
     (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
+    # Upstream defaults this to OFF outside their CI builds
+    (lib.cmakeBool "MUSE_MODULE_AUDIO_PIPEWIRE" stdenv.hostPlatform.isLinux)
   ]
   # Use our versions of system libraries, see:
   # https://github.com/musescore/MuseScore/issues/11572
@@ -140,6 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
+    pipewire
     qt6.qtwayland
   ];
 
