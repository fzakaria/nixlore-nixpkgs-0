From: "Himura Kazuto" <glagol15@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocenaudio: 3.20.1 -> 3.22.2
Date: Tue, 24 Nov 2026 06:10:41 +0000
Message-ID: <592439.patch.104f1fa09cf3@nixpkgs.nixlore.dev>
In-Reply-To: <592439@nixpkgs.nixlore.dev>
References: <592439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592439/commits/104f1fa09cf324c3faf103e8eec9ade48ff4236d
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocenaudio/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
index b508ed7da001..e6ed75f114b6 100644
--- a/pkgs/by-name/oc/ocenaudio/package.nix
+++ b/pkgs/by-name/oc/ocenaudio/package.nix
@@ -10,16 +10,18 @@
   bzip2,
   libpulseaudio,
   xz,
+  libxcrypt-legacy,
+  pipewire,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocenaudio";
-  version = "3.20.1";
+  version = "3.22.2";
 
   src = fetchurl {
     name = "ocenaudio.deb";
     url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v${finalAttrs.version}";
-    hash = "sha256-flO5jlWZllUPl31okwmNjHI/9ctR0pziUx4/i+YRWQY=";
+    hash = "sha256-/iMkScPmqlUNV3ddhEK/LonHd66kOK5NqOVxtoQhiRk=";
   };
 
   autoPatchelfIgnoreMissingDeps = [
@@ -40,8 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
     alsa-lib
     libpulseaudio
+    libxcrypt-legacy
   ];
 
+  dontWrapQtApps = true;
+  appendRunpaths = [ "${pipewire}/lib" ];
+
   dontBuild = true;
   dontStrip = true;
 
@@ -54,8 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/opt/ocenaudio/bin/ocenaudio" "ocenaudio"
     mkdir -p $out/share/licenses/ocenaudio
     mv $out/bin/ocenaudio_license.txt $out/share/licenses/ocenaudio/LICENSE
-    # Create symlink bzip2 library
-    ln -s ${bzip2.out}/lib/libbz2.so.1 $out/lib/libbz2.so.1.0
 
     runHook postInstall
   '';
