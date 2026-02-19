From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] spdx-license-list-data: avoid using an env variable
Date: Thu, 19 Feb 2026 17:08:16 +0000
Message-ID: <492178.patch.60b47b68bce6@nixpkgs.nixlore.dev>
In-Reply-To: <492178@nixpkgs.nixlore.dev>
References: <492178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492178/commits/60b47b68bce6d45193688b0545e3b52e090c713a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids polluting the environment and makes
tracking cleanup for __structuredAttrs easier.
---
 .../sp/spdx-license-list-data/package.nix     | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sp/spdx-license-list-data/package.nix b/pkgs/by-name/sp/spdx-license-list-data/package.nix
index d6dba6e518dc..de5505415de6 100644
--- a/pkgs/by-name/sp/spdx-license-list-data/package.nix
+++ b/pkgs/by-name/sp/spdx-license-list-data/package.nix
@@ -3,18 +3,7 @@
   lib,
   fetchFromGitHub,
 }:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "spdx-license-list-data";
-  version = "3.27.0";
-
-  src = fetchFromGitHub {
-    owner = "spdx";
-    repo = "license-list-data";
-    rev = "v${version}";
-    hash = "sha256-TRrsxk+gtxI9KqJvFzD0Cfy1h5cZAJ2kT9KUARjlXcY=";
-  };
-
+let
   # List of file formats to package.
   _types = [
     "html"
@@ -27,6 +16,17 @@ stdenvNoCC.mkDerivation rec {
     "template"
     "text"
   ];
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "spdx-license-list-data";
+  version = "3.27.0";
+
+  src = fetchFromGitHub {
+    owner = "spdx";
+    repo = "license-list-data";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TRrsxk+gtxI9KqJvFzD0Cfy1h5cZAJ2kT9KUARjlXcY=";
+  };
 
   outputs = [ "out" ] ++ _types;
 
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
 
     mkdir -pv $out
-    for t in $_types
+    for t in ${lib.concatStringsSep " " _types}
     do
       _outpath=''${!t}
       mkdir -pv $_outpath
@@ -60,4 +60,4 @@ stdenvNoCC.mkDerivation rec {
     ];
     platforms = lib.platforms.all;
   };
-}
+})
