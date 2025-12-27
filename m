From: "Sw3d15h-F1s4" <samjt36@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everforest-gtk-theme: 0-unstable-2025-10-15 -> 0-unstable-2025-10-23
Date: Sat, 27 Dec 2025 04:36:58 +0000
Message-ID: <474498.patch.ea3294da4bc9@nixpkgs.nixlore.dev>
In-Reply-To: <474498@nixpkgs.nixlore.dev>
References: <474498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474498/commits/ea3294da4bc96bc5af9aeb05720a53ce498dd78b
X-GitHub-Login: Sw3d15h-F1s4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everforest-gtk-theme/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ev/everforest-gtk-theme/package.nix b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
index 7bb210b045fc..9b51508c8699 100644
--- a/pkgs/by-name/ev/everforest-gtk-theme/package.nix
+++ b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
@@ -4,17 +4,18 @@
   fetchFromGitHub,
   gnome-themes-extra,
   gtk-engine-murrine,
+  sassc,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "everforest-gtk-theme";
-  version = "0-unstable-2025-10-15";
+  version = "0-unstable-2025-10-23";
 
   src = fetchFromGitHub {
     owner = "Fausto-Korpsvart";
     repo = "Everforest-GTK-Theme";
-    rev = "930a5dc57f7a06e8c6538d531544e41c56dbb27a";
-    hash = "sha256-mlJE7gVElWUjJIZnAL5ztchphmaU82llol+YdKqnSxg=";
+    rev = "9b8be4d6648ae9eaae3dd550105081f8c9054825";
+    hash = "sha256-XHO6NoXJwwZ8gBzZV/hJnVq5BvkEKYWvqLBQT00dGdE=";
   };
 
   propagatedUserEnvPkgs = [
@@ -23,6 +24,7 @@ stdenvNoCC.mkDerivation {
 
   buildInputs = [
     gnome-themes-extra
+    sassc
   ];
 
   dontBuild = true;
@@ -31,9 +33,13 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
     mkdir -p "$out/share/"{themes,icons}
     cp -a icons/* "$out/share/icons/"
-    cp -a themes/* "$out/share/themes/"
+    bash themes/install.sh -d "$out/share/themes" -c dark -n Everforest
+    bash themes/install.sh -d "$out/share/themes" -c light -n Everforest
     runHook postInstall
   '';
+  # Use either "Everforest-Dark" or "Everforest-Light" for the theme name.
+
+  dontFixup = true;
 
   meta = {
     description = "Everforest colour palette for GTK";
