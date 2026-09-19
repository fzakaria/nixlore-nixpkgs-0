From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libebml: 1.4.5 -> 1.4.7
Date: Sat, 19 Sep 2026 15:16:57 +0000
Message-ID: <564959.patch.59ee8b5c166a@nixpkgs.nixlore.dev>
In-Reply-To: <564959@nixpkgs.nixlore.dev>
References: <564959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564959/commits/59ee8b5c166a1cd4007322ceec1d4a6ba5159d11
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libebml/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libebml/package.nix b/pkgs/by-name/li/libebml/package.nix
index 9bf2b689cea7..f4ef5edf6771 100644
--- a/pkgs/by-name/li/libebml/package.nix
+++ b/pkgs/by-name/li/libebml/package.nix
@@ -2,33 +2,26 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
+  utf8cpp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libebml";
-  version = "1.4.5";
+  version = "1.4.7";
 
   src = fetchFromGitHub {
     owner = "Matroska-Org";
     repo = "libebml";
     rev = "release-${finalAttrs.version}";
-    sha256 = "sha256-PIVBePTWceMgiENdaL9lvXIL/RQIrtg7l0OG2tO0SU8=";
+    sha256 = "sha256-myXqGGFfL+CuaOwwNuSZC4+fgqcQNRzhWN0jrY3k5r8=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "libebml-fix-cmake-4.patch";
-      url = "https://github.com/Matroska-Org/libebml/commit/6725c5f0169981cb0bd2ee124fbf0d8ca30b762d.patch";
-      hash = "sha256-q62EWnJmQzBtra1xL0N7rC4RARJZQ/HAVyorzvB7XFY=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
+    utf8cpp
   ];
 
   cmakeFlags = [
