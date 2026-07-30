From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plus42: add raw2txt and txt2raw to output
Date: Thu, 30 Jul 2026 03:01:08 +0000
Message-ID: <547289.patch.df1ce02860d7@nixpkgs.nixlore.dev>
In-Reply-To: <547289@nixpkgs.nixlore.dev>
References: <547289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547289/commits/df1ce02860d7ecdf4ea14b71a5f9a894f2459c2a
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plus42/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plus42/package.nix b/pkgs/by-name/pl/plus42/package.nix
index 38503d07f6f8..5e3cd044260b 100644
--- a/pkgs/by-name/pl/plus42/package.nix
+++ b/pkgs/by-name/pl/plus42/package.nix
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
 
-    install -m755 gtk/plus42dec gtk/plus42bin $out/bin
+    install -m755 gtk/plus42dec gtk/plus42bin gtk/raw2txt gtk/txt2raw $out/bin
     install -m644 README $out/share/doc/plus42/README
 
     install -m644 gtk/icon-48x48.png $out/share/icons/hicolor/48x48/apps/plus42.png
