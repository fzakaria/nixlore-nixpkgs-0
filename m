From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] free42: add raw2txt and txt2raw to output
Date: Thu, 30 Jul 2026 03:01:07 +0000
Message-ID: <547289.patch.cde056d4650c@nixpkgs.nixlore.dev>
In-Reply-To: <547289@nixpkgs.nixlore.dev>
References: <547289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547289/commits/cde056d4650c112bded30e8e21e9184e7e55bba3
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free42/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index 96a639a3260c..fbeaddd1bb77 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     make --jobs=$NIX_BUILD_CORES -C gtk AUDIO_ALSA=1
     make -C gtk clean
     make --jobs=$NIX_BUILD_CORES -C gtk AUDIO_ALSA=1 BCD_MATH=1
+    make --jobs=$NIX_BUILD_CORES -C gtk raw2txt txt2raw
 
     runHook postBuild
   '';
@@ -82,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
                         $out/share/icons/hicolor/48x48/apps \
                         $out/share/icons/hicolor/128x128/apps
 
-    install -m755 gtk/free42dec gtk/free42bin $out/bin
+    install -m755 gtk/free42dec gtk/free42bin gtk/raw2txt gtk/txt2raw $out/bin
     install -m644 README $out/share/doc/free42/README
 
     install -m644 gtk/icon-48x48.png $out/share/icons/hicolor/48x48/apps/free42.png
