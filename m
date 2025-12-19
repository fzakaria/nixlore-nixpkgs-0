From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minder: 1.17.0 -> 2.0.2
Date: Fri, 19 Dec 2025 13:09:06 +0000
Message-ID: <472375.patch.5eb0620debdd@nixpkgs.nixlore.dev>
In-Reply-To: <472375@nixpkgs.nixlore.dev>
References: <472375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472375/commits/5eb0620debdd9d00e77c4af1706d1d7b651306b1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/phase1geo/minder/compare/1.17.0...2.0.2
---
 pkgs/by-name/mi/minder/package.nix | 35 ++++++++++--------------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/mi/minder/package.nix b/pkgs/by-name/mi/minder/package.nix
index 232fac6e6692..f1a0a843ef46 100644
--- a/pkgs/by-name/mi/minder/package.nix
+++ b/pkgs/by-name/mi/minder/package.nix
@@ -6,33 +6,30 @@
   meson,
   ninja,
   pkg-config,
-  python3,
-  shared-mime-info,
   vala,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   cairo,
   discount,
   glib,
-  gtk3,
-  gtksourceview4,
-  hicolor-icon-theme, # for setup-hook
+  gtk4,
+  gtksourceview5,
   json-glib,
   libarchive,
   libgee,
-  libhandy,
+  libwebp,
   libxml2,
   pantheon,
 }:
 
 stdenv.mkDerivation rec {
   pname = "minder";
-  version = "1.17.0";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "phase1geo";
     repo = "minder";
-    rev = version;
-    sha256 = "sha256-LZm2TLUugW/lSHp+y3Sz9IacQCEFQloVnZ9MoBjqHvI=";
+    tag = version;
+    hash = "sha256-+aAzM+OOOLwF4PJotdYSfFJu8gYp3I2E2r9fNTjJOs4=";
   };
 
   nativeBuildInputs = [
@@ -40,32 +37,24 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    python3
-    shared-mime-info
     vala
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     cairo
     discount
     glib
-    gtk3
-    gtksourceview4
-    hicolor-icon-theme
+    gtk4
+    gtksourceview5
     json-glib
     libarchive
     libgee
-    libhandy
+    libwebp
     libxml2
-    pantheon.granite
+    pantheon.granite7
   ];
 
-  postPatch = ''
-    chmod +x meson/post_install.py
-    patchShebangs meson/post_install.py
-  '';
-
   postFixup = ''
     for x in $out/bin/*; do
       ln -vrs $x "$out/bin/''${x##*.}"
