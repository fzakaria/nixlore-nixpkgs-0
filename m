From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: provide XKB data for the PCSX2 AppImage
Date: Thu, 26 Nov 2026 22:37:15 +0000
Message-ID: <593890.patch.b90d748e8b2b@nixpkgs.nixlore.dev>
In-Reply-To: <593890@nixpkgs.nixlore.dev>
References: <593890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593890/commits/b90d748e8b2b1d3bb48dc39b79ad35830b86ac14
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PCSX2's AppImage bundles libxkbcommon, which looks for the XKB database
at /usr/share/X11/xkb. The FHS environment did not provide that
directory, so Qt's Wayland platform plugin failed to create an XKB
context and PCSX2 crashed with a SIGSEGV in its setup wizard.

Add xkeyboard-config to targetPkgs.

Assisted-by: DeepSeek Harness (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/lu/lutris/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index eb48c838e4ee..cbb03a0d336a 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -74,6 +74,10 @@ buildFHSEnv {
     [
       lutris-unwrapped
 
+      # XKB data for Qt/Wayland
+      # PCSX2's AppImage expects /usr/share/X11/xkb
+      xkeyboard-config
+
       # Appimages
       fuse
 
@@ -249,8 +253,6 @@ buildFHSEnv {
       libbsd
       harfbuzz
 
-      # PCSX2 // TODO: "libgobject-2.0.so.0: wrong ELF class: ELFCLASS64"
-
       # WINE
       cups
       lcms2
