From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_03/18]_ffms:_fix_plugin_for_vapoursynth_=E2=89=A5_74?=
Date: Wed, 07 Oct 2026 07:00:56 +0000
Message-ID: <571200.patch.a0e070f7f82a@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/a0e070f7f82ad265f01fcde64d1b65e2fcc64de9
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffms/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ff/ffms/package.nix b/pkgs/by-name/ff/ffms/package.nix
index f0e65482f2f3..c08a0dc11608 100644
--- a/pkgs/by-name/ff/ffms/package.nix
+++ b/pkgs/by-name/ff/ffms/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   ffmpeg,
   zlib,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,9 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   # ffms includes a built-in vapoursynth plugin, see:
   # https://github.com/FFMS/ffms2#avisynth-and-vapoursynth-plugin
+  # Note: in vapoursynth ≥ 74 plugins must be python packages
+  passthru.pythonModule = python3;
+  passthru.requiredPythonModules = [ ];
   postInstall = ''
-    mkdir $out/lib/vapoursynth
-    ln -s $out/lib/libffms2${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/vapoursynth/libffms2${stdenv.hostPlatform.extensions.sharedLibrary}
+    pluginsDir="$out/${python3.sitePackages}/vapoursynth/plugins"
+    mkdir -p "$pluginsDir"
+    ln -s "$out"/lib/libffms2${stdenv.hostPlatform.extensions.sharedLibrary} -t "$pluginsDir/"
   '';
 
   meta = {
