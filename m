From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spotifyaio: 2.0.2 -> 2.1.0
Date: Mon, 09 Nov 2026 09:36:12 +0000
Message-ID: <585341.patch.75c07647876b@nixpkgs.nixlore.dev>
In-Reply-To: <585341@nixpkgs.nixlore.dev>
References: <585341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585341/commits/75c07647876bbee40143adf06baa91610c9b040a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/joostlek/python-spotify/releases/tag/v2.1.0
---
 pkgs/development/python-modules/spotifyaio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotifyaio/default.nix b/pkgs/development/python-modules/spotifyaio/default.nix
index 78dbe0aa0f17..a12dc3ec93db 100644
--- a/pkgs/development/python-modules/spotifyaio/default.nix
+++ b/pkgs/development/python-modules/spotifyaio/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiohttp,
+  aiointercept,
   aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
@@ -16,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "spotifyaio";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-spotify";
     tag = "v${version}";
-    hash = "sha256-Bob6JpbUaQkeH2c5YKVSUkY/FNyVTf+qtB2Rm1xCRX0=";
+    hash = "sha256-bBEhElQO36jDsEt12MI7hfhSV5zCuavkPwB3TcTTqfI=";
   };
 
   postPatch = ''
@@ -42,6 +43,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    aiointercept
     aioresponses
     syrupy
     pytest-asyncio
