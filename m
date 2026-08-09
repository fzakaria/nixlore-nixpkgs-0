From: "Tomasz Feliksik" <tomasz.feliksik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openlogi: 0.3.4 -> 0.6.25
Date: Sun, 09 Aug 2026 16:35:40 +0000
Message-ID: <550846.patch.f12c43075090@nixpkgs.nixlore.dev>
In-Reply-To: <550846@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846/commits/f12c430750906a3f7a311e0fa3ec72cbc46d5688
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AprilNEA/OpenLogi/releases/tag/v0.6.25

Two packaging changes the version alone does not explain:

preBuild is gone. Upstream has shipped a prebuilt
crates/openlogi-gui/icon/AppIcon.icns since 0.6.19, and 0.6.x no longer
contains design/icon/openlogi.svg — so rendering the icon here would fail on
a missing file. cargo-bundle picks the committed .icns straight up, which
drops both resvg and libicns from nativeBuildInputs. The rest of the hook
scrubbed crates/openlogi-gui/assets, a directory the release tarball does not
contain: cargo-bundle resolves the crate's resources = ["assets/**/*"] with a
plain glob, and a glob matching nothing is not an error, so creating it empty
changed no bundle either.

crates/openlogi-gui/build.rs now embeds the upstream gpui-component themes
at build time. Those JSON files live at the gpui-component repo ROOT rather
than inside the crate, and cargo vendoring only takes crates, so build.rs
walks the vendored tree without finding themes/catppuccin.json and panics.
Fetching the exact rev Cargo.lock pins gpui-component 0.5.2 to and setting
the documented OPENLOGI_THEMES_DIR escape hatch is the smallest fix. It has
to go through `env` because __structuredAttrs keeps plain attrs out of the
build environment.

That rev duplicates Cargo.lock, which IFD rules forbid reading at eval time,
so postPatch asserts the two still agree: a stale pin then fails in
patchPhase rather than silently embedding themes from the wrong revision.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/op/openlogi/package.nix | 48 +++++++++++++---------------
 1 file changed, 23 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 7bb48e4a0bb4..6b500719483c 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -4,15 +4,27 @@
   rustPlatform,
   fetchFromGitHub,
   cargo-bundle,
-  libicns,
-  resvg,
   nix-update-script,
   versionCheckHook,
 }:
 
+let
+  # crates/openlogi-gui/build.rs embeds gpui-component's themes, which live at
+  # that repo's root rather than inside the crate, so cargo vendoring drops them.
+  # Fetch the rev Cargo.lock pins and point build.rs's OPENLOGI_THEMES_DIR
+  # escape hatch at it. This pin follows Cargo.lock rather than openlogi's
+  # version, and nix-update does not maintain it.
+  gpuiComponentThemes = fetchFromGitHub {
+    owner = "longbridge";
+    repo = "gpui-component";
+    rev = "031555662e99a1b5a549990b47f246d475b8288a";
+    hash = "sha256-yOXdgxQgfvGN2/+OdDnl1pYti0DoGFvS3Tyqvj3Bkng=";
+  };
+in
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openlogi";
-  version = "0.3.4";
+  version = "0.6.25";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,12 +33,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AprilNEA";
     repo = "OpenLogi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-04o/Ry65CdNtycgJfqhXwTD5InUwfkr88xQ+I/5Pe4o=";
+    hash = "sha256-JziSstP3TdPVuqpZHtStT5fEy431tdFW7nB6bZvMyVA=";
   };
 
-  cargoHash = "sha256-nKQRcRsEq5JJpn0DZIssS/wAwVsj4kq9J2WmQXJ3smY=";
+  cargoHash = "sha256-MVmPZ2IDss6+HmHKGdg4Q3g4W/fJgaQRGKoeUKDiEFU=";
 
   postPatch = ''
+    grep -q 'gpui-component?rev=${gpuiComponentThemes.rev}' Cargo.lock || {
+      echo "ERROR: gpui-component revision needs update (must match Cargo.lock)"
+      exit 1
+    }
+
     # gpui-component generates its IconName enum from a sibling assets directory,
     # but cargo vendoring stores gpui-component-assets as a separate package.
     for component in "$cargoDepsCopy"/source-git-*/gpui-component-[0-9]*; do
@@ -43,8 +60,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cargo-bundle
-    libicns
-    resvg
     rustPlatform.bindgenHook
   ];
 
@@ -59,24 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "gpui_platform/runtime_shaders"
   ];
 
-  # Upstream intentionally fetches optional device images on first launch
-  # unless OPENLOGI_BUNDLE_ASSETS is set while bundling.
-  preBuild = ''
-    iconset=$(mktemp -d)
-    for size in 16 32 128 256 512; do
-      resvg \
-        --width "$size" \
-        --height "$size" \
-        design/icon/openlogi.svg \
-        "$iconset/icon_''${size}x''${size}.png"
-    done
-
-    mkdir -p crates/openlogi-gui/icon
-    png2icns crates/openlogi-gui/icon/AppIcon.icns "$iconset"/*.png
-
-    rm -rf crates/openlogi-gui/assets
-    mkdir -p crates/openlogi-gui/assets
-  '';
+  env.OPENLOGI_THEMES_DIR = "${gpuiComponentThemes}/themes";
 
   installPhase = ''
     runHook preInstall
