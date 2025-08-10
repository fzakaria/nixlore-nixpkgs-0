From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-signal: 0.16.3 -> 0.17.0
Date: Sun, 10 Aug 2025 23:42:51 +0000
Message-ID: <432651.patch.6d48c1b7bc9e@nixpkgs.nixlore.dev>
In-Reply-To: <432651@nixpkgs.nixlore.dev>
References: <432651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432651/commits/6d48c1b7bc9e6db54f156ff1372ada6d6661901e
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flare-signal/package.nix | 64 +++++++++++++++++++++---
 1 file changed, 56 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 2a54671b5f2f..ee3ad8d23303 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
   fetchFromGitLab,
+  runCommand,
   cargo,
   meson,
   ninja,
@@ -14,31 +16,60 @@
   gtksourceview5,
   rustPlatform,
   rustc,
-  appstream-glib,
+  yq,
+  appstream,
   blueprint-compiler,
   desktop-file-utils,
   wrapGAppsHook4,
 }:
 
+let
+  presage = fetchFromGitHub {
+    owner = "whisperfish";
+    repo = "presage";
+    # match with commit from Cargo.toml
+    rev = "123c1f926e359c21b34d099279ee8a92462ce96d";
+    hash = "sha256-qKpPbK5ToFnWucujDlV8qxeT+XrRGYYnm7jp8UOXgZ0=";
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.16.3";
+  # NOTE: also update presage commit
+  version = "0.17.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.com";
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-uUEeARhKhI6SvzZHLAvDgBjOxw82Yp88c6U0cHeRKoc=";
+    hash = "sha256-Zdzs9ZLvrI5rGhC1K0SLPsv/xMtJEu5vFRnH3+z/keA=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-bQiQrl+yqKDGFXN7VfS7VEWKAcT1LtoRZjWq/BwHgKw=";
-  };
+  cargoDeps =
+    let
+      cargoDeps = rustPlatform.fetchCargoVendor {
+        inherit (finalAttrs) pname version src;
+        hash = "sha256-XBUpFQy68qwrKgsKi5TeoakalNLTqolv6z5YfyiaEZI=";
+      };
+    in
+    # Replace with simpler solution:
+    # https://github.com/NixOS/nixpkgs/pull/432651#discussion_r2312796706
+    # depending on sqlx release and update in flare-signal
+    runCommand "${finalAttrs.pname}-${finalAttrs.version}-vendor-patched" { inherit cargoDeps; }
+      # https://github.com/flathub/de.schmidhuberj.Flare/commit/b1352087beaf299569c798bc69e31660712853db
+      # bash
+      ''
+        mkdir $out
+        find $cargoDeps -maxdepth 1 -exec sh -c "ln -s {} $out/\$(basename {})" \;
+        rm $out/presage-store-sqlite-*
+        cp -r $cargoDeps/presage-store-sqlite-* $out
+        chmod +w $out/presage-store-sqlite-*
+        ln -s ${presage}/.sqlx $out/presage-store-sqlite-*
+      '';
 
   nativeBuildInputs = [
-    appstream-glib # for appstream-util
+    appstream # for appstream-util
     blueprint-compiler
     desktop-file-utils # for update-desktop-database
     meson
@@ -48,8 +79,25 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     cargo
     rustc
+    # yq contains tomlq
+    yq
   ];
 
+  postPatch = ''
+    cargoPresageRev="$(tomlq -r '.dependencies.presage.rev' Cargo.toml)"
+    actualPresageRev="${presage.rev}"
+    if [ "$cargoPresageRev" != "$actualPresageRev" ]; then
+      echo ""
+      echo "fetchFromGitHub presage revision does not match revision specified in Cargo.toml"
+      echo "consider replacing fetchFromGitHub's revision with revision specified in Cargo.toml"
+      echo ""
+      echo "  fetchFromGitHub = ''${actualPresageRev}"
+      echo "  Cargo.toml = ''${cargoPresageRev}"
+      echo ""
+      exit 1
+    fi
+  '';
+
   buildInputs = [
     gtksourceview5
     libadwaita
