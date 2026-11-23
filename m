From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] github-copilot-app: fix autoPatchelfHook failures on Linux
Date: Mon, 23 Nov 2026 12:56:10 +0000
Message-ID: <592113.patch.98feaa784677@nixpkgs.nixlore.dev>
In-Reply-To: <592113@nixpkgs.nixlore.dev>
References: <592113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592113/commits/98feaa7846778b0ca45576823c521dc9939c1511
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoPatchelfHook could not satisfy two shared library dependencies:

- libpulse.so.0 and libpulse-simple.so.0 are needed by the bundled
  PulseAudio plugin but are not part of the .deb, so add libpulseaudio.
- libonnxruntime.so.1 is needed by libfoundry_local.so. Upstream does
  bundle ONNX Runtime, but only as libonnxruntime.so, so add the
  versioned symlink the SONAME requires.
---
 pkgs/by-name/gi/github-copilot-app/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index 056ece01545e..e1d8d285f2e0 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -19,6 +19,7 @@
   libsoup_3,
   openssl_3_5,
   libayatana-appindicator,
+  libpulseaudio,
 }:
 
 let
@@ -71,6 +72,7 @@ stdenv.mkDerivation {
     libsoup_3
     openssl_3_5
     libayatana-appindicator
+    libpulseaudio
     stdenv.cc.cc.lib
   ];
 
@@ -105,6 +107,11 @@ stdenv.mkDerivation {
         cp -r usr/share/* $out/share/
         cp -r usr/lib/* $out/lib/
 
+        # The bundled libonnxruntime.so has the SONAME libonnxruntime.so.1, but upstream
+        # only ships the unversioned file name, so add the missing symlink that
+        # libfoundry_local.so and the dynamic linker look up.
+        ln -sf libonnxruntime.so "$out/lib/GitHub Copilot/libonnxruntime.so.1"
+
         # Rename the main executable from github to github-copilot-app to avoid conflicts
         mv usr/bin/github $out/bin/github-copilot-app
         cp usr/bin/git-credential-copilot $out/bin/
