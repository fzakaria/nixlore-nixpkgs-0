From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anyrun: 25.9.3 -> 25.12.0
Date: Thu, 04 Dec 2025 04:18:10 +0000
Message-ID: <467720.patch.fabd163d2976@nixpkgs.nixlore.dev>
In-Reply-To: <467720@nixpkgs.nixlore.dev>
References: <467720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467720/commits/fabd163d2976d655134d5b7da5e4dfcab686c0f9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https: //github.com/anyrun-org/anyrun/releases/tag/v25.12.0
Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/an/anyrun/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index 219f5760b084..65cf9d4ee3dc 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   wrapGAppsHook4,
+  anyrun-provider,
   cairo,
   gdk-pixbuf,
   glib,
@@ -16,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anyrun";
-  version = "25.9.3";
+  version = "25.12.0";
 
   src = fetchFromGitHub {
     owner = "anyrun-org";
     repo = "anyrun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IlnFA/a9Clgbt+FuavIKWtauhtH4Fo/rGJIjJDDeYRs=";
+    hash = "sha256-KEEJLERvo04AsPo/SWHFJUmHaGGOVjUoGwA9e8GVIQQ=";
   };
 
-  cargoHash = "sha256-gP324zqfoNSYKIuTJFTWRr2fKBreVZFfZNR+jUasp/8=";
+  cargoHash = "sha256-IDrDgmksDdKw5JYY/kw+CCEIDJ6S2KARxUDSul713pw=";
 
   strictDeps = true;
   enableParallelBuilding = true;
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preFixup = ''
     gappsWrapperArgs+=(
+     --prefix PATH ":" ${lib.makeBinPath [ anyrun-provider ]}
      --prefix ANYRUN_PLUGINS : $out/lib
     )
   '';
@@ -56,7 +58,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm444 anyrun/res/style.css examples/config.ron -t $out/share/doc/anyrun/examples/
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    # This is used for detecting whether or not an Anyrun package has the provider
+    inherit anyrun-provider;
+  };
 
   meta = {
     description = "Wayland-native, highly customizable runner";
