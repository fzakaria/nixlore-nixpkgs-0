From: "mkorje" <max@mkor.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: patch hardcoded path /media/frigate/clips/faces
Date: Wed, 17 Sep 2025 06:21:34 +0000
Message-ID: <443670.patch.c9f42f781bcb@nixpkgs.nixlore.dev>
In-Reply-To: <443670@nixpkgs.nixlore.dev>
References: <443670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443670/commits/c9f42f781bcbc212f6b47d9c56342cbe3d18e828
X-GitHub-Login: mkorje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 63f1a1944e37..45429fbba313 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -9,6 +9,7 @@
   sqlite-vec,
   frigate,
   nixosTests,
+  fetchpatch,
 }:
 
 let
@@ -77,6 +78,11 @@ python3Packages.buildPythonApplication rec {
 
   patches = [
     ./constants.patch
+    # Fixes hardcoded path /media/frigate/clips/faces. Remove in next version.
+    (fetchpatch {
+      url = "https://github.com/blakeblackshear/frigate/commit/b86e6e484f64bd43b64d7adebe78671a7a426edb.patch";
+      hash = "sha256-1+n0n0yCtjfAHkXzsZdIF0iCVdPGmsG7l8/VTqBVEjU=";
+    })
     ./ffmpeg.patch
   ];
 
