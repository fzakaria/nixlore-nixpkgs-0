From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] deskflow: drop evdev.xml rules patch
Date: Thu, 15 Oct 2026 19:16:22 +0000
Message-ID: <574567.patch.024ec0ba8b55@nixpkgs.nixlore.dev>
In-Reply-To: <574567@nixpkgs.nixlore.dev>
References: <574567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574567/commits/024ec0ba8b5582472691329d239c4cb6e9db91cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AppUtilUnix.cpp substitution hardcoding the xkeyboard_config
store path no longer applies as of upstream v1.27.0, which drops
that file reference. Remove the now-unused patch and the
xkeyboard_config input ahead of the version bump.

(cherry picked from commit aca8697c96cd914d67b8a5ef32b21b767d409d3b)
---
 pkgs/by-name/de/deskflow/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index 6a562cd53954..eb0ac58bd12a 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -35,7 +35,6 @@
   libxtst,
   wayland,
   wayland-protocols,
-  xkeyboard_config,
 
   # Update script for `passthru`.
   nix-update-script,
@@ -95,8 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace src/lib/deskflow/unix/AppUtilUnix.cpp \
-        --replace-fail "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboard_config}/share/X11/xkb/rules/evdev.xml"
       substituteInPlace deploy/linux/deploy.cmake \
         --replace-fail 'message(FATAL_ERROR "Unable to read file /etc/os-release")' 'set(RELEASE_FILE_CONTENTS "")'
     ''}
