From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-tweaks: 0-unstable-2024-04-27 -> 0.1.0
Date: Sat, 21 Feb 2026 13:47:24 +0000
Message-ID: <492777.patch.fb54e57937f1@nixpkgs.nixlore.dev>
In-Reply-To: <492777@nixpkgs.nixlore.dev>
References: <492777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492777/commits/fb54e57937f18f48cc311602adf29c6d95f3d047
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/labwc/labwc-tweaks/compare/9007079640e0f38c1d69ac94899229354a5c67b2...9007079640e0f38c1d69ac94899229354a5c67b2
---
 pkgs/by-name/la/labwc-tweaks/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/la/labwc-tweaks/package.nix b/pkgs/by-name/la/labwc-tweaks/package.nix
index e84c7d90b9a0..fa7e18588bac 100644
--- a/pkgs/by-name/la/labwc-tweaks/package.nix
+++ b/pkgs/by-name/la/labwc-tweaks/package.nix
@@ -10,15 +10,15 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-tweaks";
-  version = "0-unstable-2024-04-27";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-tweaks";
-    rev = "9007079640e0f38c1d69ac94899229354a5c67b2";
-    hash = "sha256-klKPHAhJ6fedFojXPfesjs1dG5NJhBZkzynhka5vD8M=";
+    tag = finalAttrs.version;
+    hash = "sha256-himbdQ3cu+9NnbO5mYOKh30WIp55lSIkwvHAC89IzC8=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   strictDeps = true;
 
   postPatch = ''
-    substituteInPlace tweaks-qt/gen-layout-list --replace-fail /usr/share/X11/xkb ${xkeyboard_config}/share/X11/xkb
+    substituteInPlace bin/gen-layout-list --replace-fail /usr/share/X11/xkb ${xkeyboard_config}/share/X11/xkb
   '';
 
   passthru.updateScript = unstableGitUpdater { };
@@ -52,4 +52,4 @@ stdenv.mkDerivation {
       romildo
     ];
   };
-}
+})
