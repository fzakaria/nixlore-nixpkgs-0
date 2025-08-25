From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liferea: 1.16-RC2 -> 1.16.1
Date: Mon, 25 Aug 2025 11:48:17 +0000
Message-ID: <436753.patch.b241bf27455f@nixpkgs.nixlore.dev>
In-Reply-To: <436753@nixpkgs.nixlore.dev>
References: <436753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436753/commits/b241bf27455f10eabd48c615091f68cc9784b582
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lwindolf/liferea/compare/v1.16-RC2...v1.16.1
---
 pkgs/by-name/li/liferea/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
index 2611b3396f91..fd463456ca6f 100644
--- a/pkgs/by-name/li/liferea/package.nix
+++ b/pkgs/by-name/li/liferea/package.nix
@@ -17,7 +17,7 @@
   libnotify,
   gtk3,
   gsettings-desktop-schemas,
-  libpeas,
+  libpeas2,
   libsecret,
   gobject-introspection,
   glib-networking,
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation rec {
   pname = "liferea";
-  version = "1.16-RC2";
+  version = "1.16.1";
 
   src = fetchurl {
     url = "https://github.com/lwindolf/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-yOfePUcr6NauNQjkWnSxPD5tJSqx5OSTFGUxOz3hDhg=";
+    hash = "sha256-4KmqxG8D0vwrMlBo5qGBIUdKpB8wCGAhYyqSyvn2muw=";
   };
 
   nativeBuildInputs = [
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libxslt
     sqlite
     libsoup_3
-    libpeas
+    libpeas2
     gsettings-desktop-schemas
     json-glib
     libsecret
@@ -68,6 +68,9 @@ stdenv.mkDerivation rec {
   postFixup = ''
     buildPythonPath ${python3Packages.pycairo}
     patchPythonScript $out/lib/liferea/plugins/trayicon.py
+
+    buildPythonPath ${python3Packages.requests}
+    patchPythonScript $out/lib/liferea/plugins/download-manager.py
   '';
 
   passthru.updateScript = gitUpdater {
