From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio: replace systemd dependency with systemdLibs
Date: Tue, 08 Sep 2026 20:59:02 +0000
Message-ID: <561419.patch.9ae024d50677@nixpkgs.nixlore.dev>
In-Reply-To: <561419@nixpkgs.nixlore.dev>
References: <561419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561419/commits/9ae024d50677789d71ac2ad959a4881805cf5093
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index d166190cffc6..a25d261b3a88 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -29,7 +29,7 @@
   fftwFloat,
   soxr,
   speexdsp,
-  systemd,
+  systemdLibs,
   webrtc-audio-processing_1,
   gst_all_1,
   check,
@@ -43,7 +43,7 @@
 
   x11Support ? false,
 
-  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 
   # Whether to support the JACK sound system as a backend.
   jackaudioSupport ? false,
@@ -150,7 +150,7 @@ stdenv.mkDerivation rec {
       libxi
       libxtst
     ]
-    ++ lib.optional useSystemd systemd
+    ++ lib.optional useSystemd systemdLibs
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib
       udev
