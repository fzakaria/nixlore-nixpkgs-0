From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] freerdp: 3.18.0 -> 3.19.1, set updateScript
Date: Tue, 09 Dec 2025 07:11:34 +0000
Message-ID: <469210.patch.ba7989a483eb@nixpkgs.nixlore.dev>
In-Reply-To: <469210@nixpkgs.nixlore.dev>
References: <469210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469210/commits/ba7989a483eb91a5d677410080b68bb45618ed6d
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://www.freerdp.com/2025/12/12/3_19_1-release
---
 pkgs/by-name/fr/freerdp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index b8bfd2e52c9f..55b0bceb3c6c 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -65,11 +65,12 @@
 
   gnome-remote-desktop,
   remmina,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.18.0";
+  version = "3.19.1";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
@@ -213,9 +214,11 @@ stdenv.mkDerivation (finalAttrs: {
       --set SDL_VIDEODRIVER wayland
   '';
 
-  passthru.tests = {
-    inherit remmina;
-    inherit gnome-remote-desktop;
+  passthru = {
+    tests = {
+      inherit gnome-remote-desktop remmina;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
