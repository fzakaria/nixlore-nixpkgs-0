From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] speechd: make more explicit python packages
Date: Sun, 14 Dec 2025 17:35:00 +0000
Message-ID: <470797.patch.bea958bc8539@nixpkgs.nixlore.dev>
In-Reply-To: <470797@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797/commits/bea958bc8539bdc46289d961877c497bd0b7222c
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index d7009095235b..2baabc453788 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -36,9 +36,6 @@
   nixosTests,
 }:
 
-let
-  inherit (python3Packages) python pyxdg wrapPython;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "speech-dispatcher";
   version = "0.12.1";
@@ -74,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     itstool
     texinfo
-    wrapPython
+    python3Packages.wrapPython
   ];
 
   buildInputs = [
@@ -83,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsndfile
     libao
     libpulseaudio
-    python
+    python3Packages.python
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     systemdMinimal # libsystemd
@@ -104,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   pythonPath = [
-    pyxdg
+    python3Packages.pyxdg
   ];
 
   configureFlags = [
