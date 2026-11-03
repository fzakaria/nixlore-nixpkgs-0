From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slade: refactor
Date: Tue, 03 Nov 2026 13:52:20 +0000
Message-ID: <582692.patch.8d9302518bd3@nixpkgs.nixlore.dev>
In-Reply-To: <582692@nixpkgs.nixlore.dev>
References: <582692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582692/commits/8d9302518bd31ca73ab0da2f8bb9bd863f58d818
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade/package.nix | 51 ++++++++++++++++---------------
 1 file changed, 26 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
index 5b656dc8daa4..6e79c5b6711f 100644
--- a/pkgs/by-name/sl/slade/package.nix
+++ b/pkgs/by-name/sl/slade/package.nix
@@ -3,26 +3,26 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  pkg-config,
-  which,
-  zip,
-  wxwidgets_3_3,
-  gtk3,
-  sfml_2,
-  fluidsynth,
+  cpptrace,
   curl,
+  fluidsynth,
   ftgl,
   glew,
-  lua5_5,
-  mpg123,
-  wrapGAppsHook3,
-  libwebp,
   glm,
-  libxmp,
+  gtk3,
   libarchive,
-  cpptrace,
-  nlohmann_json,
+  libwebp,
+  libxmp,
+  lua5_5,
   md4c,
+  mpg123,
+  nlohmann_json,
+  pkg-config,
+  sfml_2,
+  which,
+  wrapGAppsHook3,
+  wxwidgets_3_3,
+  zip,
 }:
 
 let
@@ -46,27 +46,27 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     which
-    zip
     wrapGAppsHook3
+    zip
   ];
 
   buildInputs = [
-    wxwidgets_3_3
-    gtk3
-    sfml_2
-    fluidsynth
+    cpptrace
     curl
+    fluidsynth
     ftgl
     glew
-    lua
-    mpg123
-    libwebp
     glm
-    libxmp
+    gtk3
     libarchive
-    cpptrace
-    nlohmann_json
+    libwebp
+    libxmp
+    lua
     md4c
+    mpg123
+    nlohmann_json
+    sfml_2
+    wxwidgets_3_3
   ];
 
   cmakeFlags = [
@@ -76,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
 
+  # Force x11/xwayland to workaround the 3D view "spinning out" when running under wayland.
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix GDK_BACKEND : x11
