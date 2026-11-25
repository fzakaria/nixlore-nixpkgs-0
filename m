From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtas: 1.4.6 -> 1.4.8
Date: Wed, 25 Nov 2026 17:46:08 +0000
Message-ID: <593180.patch.f10ad022511b@nixpkgs.nixlore.dev>
In-Reply-To: <593180@nixpkgs.nixlore.dev>
References: <593180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593180/commits/f10ad022511b5d068d1fa32296d031503738b39d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit f5c5e1b9d77b08d100f9919f1c124c0f2477ff4a)
---
 pkgs/by-name/li/libtas/package.nix | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index 90e7c80c16a6..90a32e5e3d38 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchurl,
-  fetchpatch2,
   autoreconfHook,
   pkg-config,
   SDL2,
@@ -11,6 +9,8 @@
   ffmpeg,
   lua5_4,
   qt5,
+  libxcb,
+  libcap,
   libxi,
   file,
   binutils,
@@ -22,26 +22,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtas";
-  version = "1.4.6";
+  version = "1.4.8";
 
   src = fetchFromGitHub {
     owner = "clementgallet";
     repo = "libTAS";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/hyKJ8HGLN7hT+9If/lcp0C7GnhJMRpc7EKDgA1kQcI=";
+    hash = "sha256-2b+Cqzk3VDhBV+Wke37z6VrVymavZq3xGiJDY9uQ5G4=";
   };
-  patches = [
-    # Fixes `undefined symbol: SDL_Log` errors
-    (fetchurl {
-      url = "https://github.com/clementgallet/libTAS/commit/779ff0fb0f3accfc62949680d85ecf96b28d18ef.patch";
-      hash = "sha256-xAaTWIXt8FkMu6GE5mBWtLypROFZ1aEqmBTtG+6rTWk=";
-    })
-    # Fix build with gcc15
-    (fetchpatch2 {
-      url = "https://github.com/clementgallet/libTAS/commit/9699b158c522cf778bcdf626d0520fdd0a8b83aa.patch?full_index=1";
-      hash = "sha256-vM1f6rvKIFyzEGJ7k+b/Zp4gAv8u6mdDUD5evV+hCJU=";
-    })
-  ];
+
+  # The install hook would setcap the binary, which the build sandbox forbids
+  postPatch = ''
+    substituteInPlace src/program/Makefile.am \
+      --replace-fail "command -v setcap" "false"
+  '';
 
   nativeBuildInputs = [
     autoreconfHook
@@ -54,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     lua5_4
     qt5.qtbase
+    libxcb
+    libcap
   ];
 
   configureFlags = [
