From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdscribble: 0.25 -> 0.26, versionCheckHook
Date: Thu, 12 Nov 2026 18:20:34 +0000
Message-ID: <587300.patch.bfa03511bcba@nixpkgs.nixlore.dev>
In-Reply-To: <587300@nixpkgs.nixlore.dev>
References: <587300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587300/commits/bfa03511bcba9390b10167b5c7ca314c89c86493
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdscribble/package.nix | 26 ++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mp/mpdscribble/package.nix b/pkgs/by-name/mp/mpdscribble/package.nix
index 8d021cc4fe6a..d55ac37ebd6a 100644
--- a/pkgs/by-name/mp/mpdscribble/package.nix
+++ b/pkgs/by-name/mp/mpdscribble/package.nix
@@ -10,15 +10,19 @@
   libgcrypt,
   libmpdclient,
   systemdLibs,
+  fmt,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpdscribble";
-  version = "0.25";
+  version = "0.26";
+
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://www.musicpd.org/download/mpdscribble/${finalAttrs.version}/mpdscribble-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-IPidlFv1F8TWi/d6d6NZ/bE4QqsSlejSHtp5vitbNc4=";
+    sha256 = "sha256-udWCm4nEZXByVsFAAA4aBLHZ06/lDbRqhDz17lS/Ywk=";
   };
 
   mesonFlags = [
@@ -26,30 +30,34 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "systemd_system_unit_dir" "etc/systemd/system")
   ];
 
-  postPatch = ''
-    sed '1i#include <ctime>' -i src/Log.cxx # gcc12
-  '';
-
   nativeBuildInputs = [
     pkg-config
     meson
     ninja
   ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   buildInputs = [
     libmpdclient
     curl
     boost
     libgcrypt
+    fmt
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux systemdLibs;
 
+  doInstallCheck = true;
+
   meta = {
     description = "MPD client which submits info about tracks being played to a scrobbler";
     homepage = "https://www.musicpd.org/clients/mpdscribble/";
     license = lib.licenses.gpl2Plus;
-    maintainers = [
-      lib.maintainers.sohalt
-      lib.maintainers.kybe236
+    maintainers = with lib.maintainers; [
+      sohalt
+      kybe236
     ];
     platforms = lib.platforms.unix;
     mainProgram = "mpdscribble";
