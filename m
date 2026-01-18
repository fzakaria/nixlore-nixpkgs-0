From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] snapshot: Switch to new glycin setup hook
Date: Sun, 18 Jan 2026 17:57:18 +0000
Message-ID: <481377.patch.9d5515710bd2@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/9d5515710bd292541c5a274a56bef2cc8f2905df
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapshot/package.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sn/snapshot/package.nix b/pkgs/by-name/sn/snapshot/package.nix
index 27f72987a679..449fe3e4e350 100644
--- a/pkgs/by-name/sn/snapshot/package.nix
+++ b/pkgs/by-name/sn/snapshot/package.nix
@@ -6,9 +6,7 @@
   glycin-loaders,
   cargo,
   desktop-file-utils,
-  jq,
   meson,
-  moreutils,
   ninja,
   pkg-config,
   rustc,
@@ -34,19 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NVj2+ODTiylQtrrZue7COCSb7f7c5w+1iijK1pRebOk=";
   };
 
-  patches = [
-    # Fix paths in glycin library
-    libglycin.passthru.glycin3PathsPatch
-  ];
-
   cargoVendorDir = "vendor";
 
   nativeBuildInputs = [
     cargo
     desktop-file-utils
-    jq
+    libglycin.patchVendorHook
     meson
-    moreutils # sponge is used in postPatch
     ninja
     pkg-config
     rustc
@@ -56,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
+    libglycin.setupHook
+    glycin-loaders
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
@@ -70,13 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # Replace hash of file we patch in vendored glycin.
-    jq \
-      --arg hash "$(sha256sum vendor/glycin/src/sandbox.rs | cut -d' ' -f 1)" \
-      '.files."src/sandbox.rs" = $hash' \
-      vendor/glycin/.cargo-checksum.json \
-      | sponge vendor/glycin/.cargo-checksum.json
-
     substituteInPlace src/meson.build --replace-fail \
       "'src' / rust_target / meson.project_name()" \
       "'src' / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / meson.project_name()"
@@ -86,8 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(
       # vp8enc preset
       --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
-      # See https://gitlab.gnome.org/sophie-h/glycin/-/blob/0.1.beta.2/glycin/src/config.rs#L44
-      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
     )
   '';
 
