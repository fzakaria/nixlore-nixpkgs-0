From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turntable: 0.3.3 -> 0.4.0
Date: Sat, 20 Dec 2025 02:50:57 +0000
Message-ID: <472592.patch.f14b363e93ef@nixpkgs.nixlore.dev>
In-Reply-To: <472592@nixpkgs.nixlore.dev>
References: <472592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472592/commits/f14b363e93ef1b1c8e0e84005a1188000b81837f
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turntable/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/turntable/package.nix b/pkgs/by-name/tu/turntable/package.nix
index 44066eaf0c13..078190806a3c 100644
--- a/pkgs/by-name/tu/turntable/package.nix
+++ b/pkgs/by-name/tu/turntable/package.nix
@@ -12,7 +12,9 @@
   libsoup_3,
   json-glib,
   libsecret,
+  libglycin,
   glib-networking,
+  glycin-loaders,
 
   # Per the upstream request. Key owned by Aleksana
   lastfmKey ? "b5027c5178ca2abfcc31bd04397c3c0e",
@@ -21,14 +23,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "turntable";
-  version = "0.3.3";
+  version = "0.4.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "GeopJr";
     repo = "Turntable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fBduW49eNOEzRVBb72zcB5arTjTiRUy8jE3sSMjPITE=";
+    hash = "sha256-Rvkzh2Cila6ZhQZyX5zzUrWane6nLAjrwnKk0LPWKuE=";
   };
 
   nativeBuildInputs = [
@@ -45,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsoup_3
     json-glib
     libsecret
+    libglycin
     glib-networking
   ];
 
@@ -55,6 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
+    )
+  '';
+
   meta = {
     description = "Scrobbles your music to multiple services with playback controls for MPRIS players";
     longDescription = ''
