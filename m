From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distroshelf: 1.0.15 -> 1.3.0
Date: Sat, 06 Dec 2025 23:07:33 +0000
Message-ID: <468565.patch.b8bc6eed2bf8@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565/commits/b8bc6eed2bf8f97773d28e3352ee9f8b8d8c0f65
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distroshelf/package.nix | 69 ++++++++++++++++++-------
 1 file changed, 50 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/di/distroshelf/package.nix b/pkgs/by-name/di/distroshelf/package.nix
index 24b00d5daacf..cbae7c083041 100644
--- a/pkgs/by-name/di/distroshelf/package.nix
+++ b/pkgs/by-name/di/distroshelf/package.nix
@@ -1,52 +1,83 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  wrapGAppsHook4,
-  desktop-file-utils,
-  rustPlatform,
+  appstream,
   cargo,
-  rustc,
-  pkg-config,
+  curl,
+  desktop-file-utils,
+  distrobox,
+  fetchFromGitHub,
+  gettext,
+  gdk-pixbuf,
   glib,
+  gsettings-desktop-schemas,
+  gtk4,
+  lib,
   libadwaita,
+  makeWrapper,
+  meson,
+  ninja,
   nix-update-script,
+  pango,
+  pkg-config,
+  rustc,
+  rustPlatform,
+  vte-gtk4,
+  stdenv,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "distroshelf";
-  version = "1.0.15";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "ranfdev";
     repo = "DistroShelf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4rNdp0g/QaiLnKGC4baYAq29dxluyZ+9TgeBlqidRp0=";
+    hash = "sha256-dGz9mDcQ9lBqkLomHg0kamWZ56G/+d9YKHWPF5u5FAg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-5luI46rSgB+N0OKQzSopEhCCEnwAhMabRit9MtsSSVA=";
+    hash = "sha256-lNKWcpdIr1tm2m50B9uOqFQvhndAEM5ADmmPBPb8sj4=";
   };
 
   nativeBuildInputs = [
-    meson
-    ninja
-    wrapGAppsHook4
-    rustPlatform.cargoSetupHook
+    appstream
     cargo
-    rustc
     desktop-file-utils
+    gettext
+    gtk4
+    makeWrapper
+    meson
+    ninja
     pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+    wrapGAppsHook4
   ];
 
   buildInputs = [
-    glib
+    curl
+    distrobox
     libadwaita
+    gdk-pixbuf
+    glib
+    gsettings-desktop-schemas
+    gtk4
+    pango
+    vte-gtk4
   ];
 
+  preFixup = ''
+    wrapProgram "$out/bin/distroshelf" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          distrobox
+        ]
+      } \
+      --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
