From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realvnc-vnc-viewer: fix src on x86_64-linux
Date: Mon, 28 Sep 2026 04:33:46 +0000
Message-ID: <567738.patch.4c5050191af8@nixpkgs.nixlore.dev>
In-Reply-To: <567738@nixpkgs.nixlore.dev>
References: <567738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567738/commits/4c5050191af8ebf1d201927705dbc21b53f62e20
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/re/realvnc-vnc-viewer/linux.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
index 95053e3e47dc..20ea3279a7a9 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
@@ -2,7 +2,7 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
-  rpmextract,
+  dpkg,
   libx11,
   libxext,
   pname,
@@ -16,16 +16,16 @@ stdenv.mkDerivation (finalAttrs: {
   src =
     {
       "x86_64-linux" = fetchurl rec {
-        name = "VNC-Viewer-${finalAttrs.version}-Linux-x64.rpm";
-        url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
-        hash = "sha256-rIOP7d8qrOeMgaQRYo+GRXT1fLnPegdpONT0p5aBCxM=";
+        name = "VNC-Viewer-${finalAttrs.version}-Linux-x64.deb";
+        url = "https://web.archive.org/web/20251201122208/https://downloads.realvnc.com/download/file/viewer.files/${name}";
+        hash = "sha256-BePHXgU1B0kve5o/LXWSWsa13JJJr3OubBrFG8XWqrs=";
       };
     }
     .${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   nativeBuildInputs = [
     autoPatchelfHook
-    rpmextract
+    dpkg
   ];
   buildInputs = [
     libx11
@@ -33,10 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.cc.libgcc or null
   ];
 
-  unpackPhase = ''
-    rpmextract $src
-  '';
-
   postPatch = ''
     substituteInPlace ./usr/share/applications/realvnc-vncviewer.desktop \
       --replace /usr/share/icons/hicolor/48x48/apps/vncviewer48x48.png vncviewer48x48.png
