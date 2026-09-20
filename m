From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ppp: 2.5.2 -> 2.5.4
Date: Sun, 20 Sep 2026 11:53:55 +0000
Message-ID: <565218.patch.f3294b44d8c6@nixpkgs.nixlore.dev>
In-Reply-To: <565218@nixpkgs.nixlore.dev>
References: <565218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565218/commits/f3294b44d8c6cec2a04b6b416602964f0b38e354
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Addresses CVE-2026-75883 and CVE-2026-85495
- Added passthru.updateScript
- Removed obsolete GCC 15 patch
- Fix deprecated substituteInPlace --replace argument
---
 pkgs/by-name/pp/ppp/package.nix | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index 547c7ee8f7dd..1aec75556b2f 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -3,6 +3,7 @@
   bash,
   fetchFromGitHub,
   fetchpatch,
+  gitUpdater,
   lib,
   libpcap,
   libxcrypt,
@@ -16,25 +17,16 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.5.2";
+  version = "2.5.4";
   pname = "ppp";
 
   src = fetchFromGitHub {
     owner = "ppp-project";
     repo = "ppp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NV8U0F8IhHXn0YuVbfFr992ATQZaXA16bb5hBIwm9Gs=";
+    hash = "sha256-UPYWsu6yEWRZ7SwFjINF4xbK/gmSvNEEC1vw7wfXsn8=";
   };
 
-  patches = [
-    # Fix build with gcc15
-    # https://github.com/ppp-project/ppp/pull/548
-    (fetchpatch {
-      url = "https://github.com/ppp-project/ppp/commit/05361692ee7d6260ce5c04c9fa0e5a1aa7565323.patch";
-      hash = "sha256-ybuWyA1t9IJ1Sg06a0b0tin4qssr0qzmenfGoA1X0BE=";
-    })
-  ];
-
   configureFlags = [
     "--localstatedir=/var"
     "--sysconfdir=/etc"
@@ -60,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     for file in $(find -name Makefile.linux); do
-      substituteInPlace "$file" --replace '-m 4550' '-m 550'
+      substituteInPlace "$file" --replace-fail '-m 4550' '-m 550'
     done
 
     patchShebangs --host \
@@ -84,11 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    substituteInPlace "$out/bin/pon" --replace "/usr/sbin" "$out/bin"
+    substituteInPlace "$out/bin/pon" --replace-fail "/usr/sbin" "$out/bin"
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) pppd;
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
+    tests = {
+      inherit (nixosTests) pppd;
+    };
   };
 
   meta = {
