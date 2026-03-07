From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] annotator: 2.0.0 -> 2.0.2
Date: Sat, 07 Mar 2026 04:02:37 +0000
Message-ID: <497439.patch.1827798cf787@nixpkgs.nixlore.dev>
In-Reply-To: <497439@nixpkgs.nixlore.dev>
References: <497439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497439/commits/1827798cf787b7e433aabd6896cc058acc4314cf
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/annotator/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/an/annotator/package.nix b/pkgs/by-name/an/annotator/package.nix
index 554d2dad4c29..17d1935b7f6e 100644
--- a/pkgs/by-name/an/annotator/package.nix
+++ b/pkgs/by-name/an/annotator/package.nix
@@ -8,30 +8,26 @@
   vala,
   wrapGAppsHook4,
   desktop-file-utils,
-  gtk3,
+  shared-mime-info,
+  libarchive,
   libgee,
   pantheon,
   libxml2,
-  libhandy,
   libportal-gtk4,
+  libwebp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "annotator";
-  version = "2.0.0";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "phase1geo";
     repo = "annotator";
     tag = finalAttrs.version;
-    hash = "sha256-mv3fMlYB4XcAWI6O6wN8ujNRDLZlX3ef/gKdOMYEHq0=";
+    hash = "sha256-nJxms/df5OnASbdj4a2IjHyRT5PA2EaKHkBoQsyv8T8=";
   };
 
-  postPatch = ''
-    substituteInPlace src/Application.vala \
-      --replace-fail 'Environment.set_variable( "GDK_BACKEND", "x11", true );' ""
-  '';
-
   nativeBuildInputs = [
     pkg-config
     meson
@@ -39,15 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
     vala
     wrapGAppsHook4
     desktop-file-utils
+    shared-mime-info
   ];
 
   buildInputs = [
+    libarchive
     libgee
     pantheon.granite7
     libportal-gtk4
     libxml2
-    libhandy
-    gtk3
+    libwebp
   ];
 
   meta = {
