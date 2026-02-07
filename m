From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turntable: 0.4.0 -> 0.5.1, add updateScript
Date: Sat, 07 Feb 2026 03:41:04 +0000
Message-ID: <487827.patch.16c3b2aa97ff@nixpkgs.nixlore.dev>
In-Reply-To: <487827@nixpkgs.nixlore.dev>
References: <487827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487827/commits/16c3b2aa97ff5430cfde77a4fb6c420773b554da
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/GeopJr/Turntable/releases/tag/v0.5.0
https://codeberg.org/GeopJr/Turntable/releases/tag/v0.5.1
---
 pkgs/by-name/tu/turntable/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/turntable/package.nix b/pkgs/by-name/tu/turntable/package.nix
index 28b2a8689820..60c40022a028 100644
--- a/pkgs/by-name/tu/turntable/package.nix
+++ b/pkgs/by-name/tu/turntable/package.nix
@@ -14,8 +14,11 @@
   libsecret,
   libglycin,
   libglycin-gtk4,
+  libportal,
+  libportal-gtk4,
   glib-networking,
   glycin-loaders,
+  nix-update-script,
 
   # Per the upstream request. Key owned by Aleksana
   lastfmKey ? "b5027c5178ca2abfcc31bd04397c3c0e",
@@ -24,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "turntable";
-  version = "0.4.0";
+  version = "0.5.1";
 
   src = fetchFromCodeberg {
     owner = "GeopJr";
     repo = "Turntable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rvkzh2Cila6ZhQZyX5zzUrWane6nLAjrwnKk0LPWKuE=";
+    hash = "sha256-OXZjCkVf1XOh1joDE5SBKaQmblfu+zNr+EXaqWP7HhM=";
   };
 
   nativeBuildInputs = [
@@ -51,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     libglycin-gtk4
     glycin-loaders
     glib-networking
+    libportal
+    libportal-gtk4
   ];
 
   mesonFlags = [
@@ -60,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Scrobbles your music to multiple services with playback controls for MPRIS players";
     longDescription = ''
