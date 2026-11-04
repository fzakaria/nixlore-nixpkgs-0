From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rubberband: set mesonFlags
Date: Wed, 04 Nov 2026 09:25:30 +0000
Message-ID: <583118.patch.ae6a867b183a@nixpkgs.nixlore.dev>
In-Reply-To: <583118@nixpkgs.nixlore.dev>
References: <583118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583118/commits/ae6a867b183a997d09fc27d728bce5fdc811c304
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 31616656a447..bce434dbd3a8 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -54,6 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
+    (lib.mesonEnable "jni" true)
+    (lib.mesonEnable "ladspa" true)
+    (lib.mesonEnable "lv2" true)
+    (lib.mesonEnable "vamp" true)
+    (lib.mesonEnable "cmdline" true)
+    (lib.mesonOption "fft" "fftw")
+    (lib.mesonOption "resampler" "libsamplerate")
     (lib.mesonEnable "tests" finalAttrs.doCheck)
   ];
 
