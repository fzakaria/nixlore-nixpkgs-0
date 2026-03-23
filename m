From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re2c: 4.4 -> 4.5.1
Date: Mon, 23 Mar 2026 21:20:11 +0000
Message-ID: <502824.patch.3e19a0e0144b@nixpkgs.nixlore.dev>
In-Reply-To: <502824@nixpkgs.nixlore.dev>
References: <502824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502824/commits/3e19a0e0144b83efcc831ba81d1819f053904064
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://re2c.org/releases/release_notes.html#release-4-5
- https://re2c.org/releases/release_notes.html#release-4-5-1
---
 pkgs/by-name/re/re2c/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/re/re2c/package.nix b/pkgs/by-name/re/re2c/package.nix
index e28d028c830e..0fade82de49f 100644
--- a/pkgs/by-name/re/re2c/package.nix
+++ b/pkgs/by-name/re/re2c/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   nix-update-script,
   python3,
@@ -15,23 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "re2c";
-  version = "4.4";
+  version = "4.5.1";
 
   src = fetchFromGitHub {
     owner = "skvadrik";
     repo = "re2c";
     rev = finalAttrs.version;
-    hash = "sha256-/uQOcbK63le1FsGM7RF8NDRGMk4fs2g+u3hBGX2rBv4=";
+    hash = "sha256-POdE8aKvQqfIPEIkUppZPV8t9ApT4R1AyfHXxrKvq88=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2026-2903.patch";
-      url = "https://github.com/skvadrik/re2c/commit/febeb977936f9519a25d9fbd10ff8256358cdb97.patch";
-      hash = "sha256-JqnGfK48wpbWHb3aD9Fj3DOyoqHpbjvowppY/Vg5YWA=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     python3
