From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] glycin-loaders: Move tests dependencies to `checkInputs`
Date: Sun, 18 Jan 2026 17:57:25 +0000
Message-ID: <481377.patch.7be95de14b22@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/7be95de14b22915975fc979b9796227208f5132b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk4 is only needed for tests, let’s not pull it in unless tests are actually run.

And make tests meson feature conditional on `doCheck`.

Keep not running tests by default since we will want to add glycin to gdk-pixbuf, which is a dependency of gtk4.

Co-authored-by: Max <max@privatevoid.net>
---
 pkgs/by-name/gl/glycin-loaders/package.nix | 39 ++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index ee760ac707d6..f9b97462d915 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -16,6 +16,8 @@
   meson,
   ninja,
   pkg-config,
+  python3,
+  shared-mime-info,
   rustc,
   rustPlatform,
 }:
@@ -33,12 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     rustc
     rustPlatform.cargoSetupHook
+  ]
+  ++ lib.optionals finalAttrs.finalPackage.doCheck [
+    python3
+    # Tests use Rust glycin library.
+    libglycin.patchVendorHook
   ];
 
   buildInputs = [
-    gtk4 # for GdkTexture
     cairo
-    lcms2
     libheif
     libxml2 # for librsvg crate
     librsvg
@@ -46,12 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
     libjxl
   ];
 
+  # Tests in passthru.tests to avoid dependency cycles.
+  checkInputs = [
+    glib
+    gtk4
+    lcms2
+  ];
+
   mesonFlags = [
     "-Dglycin-loaders=true"
     "-Dglycin-thumbnailer=false"
     "-Dlibglycin=false"
     "-Dlibglycin-gtk4=false"
     "-Dvapi=false"
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
   ];
 
   strictDeps = true;
@@ -59,10 +72,32 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace glycin-loaders/meson.build \
       --replace-fail "cargo_target_dir / rust_target / loader," "cargo_target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / loader,"
+  ''
+  + lib.optionalString finalAttrs.finalPackage.doCheck ''
+    chmod +x build-aux/setup-integration-test.py
+
+    patchShebangs \
+      build-aux/setup-integration-test.py
+  '';
+
+  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    # Fix test files being considered application/octet-stream
+    export XDG_DATA_DIRS=${shared-mime-info}/share:$XDG_DATA_DIRS
+
+    # fonts test will not be able to create cache without this
+    export XDG_CACHE_HOME=$(mktemp -d)
   '';
 
   env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
 
+  passthru = {
+    tests = {
+      withTests = finalAttrs.finalPackage.overrideAttrs {
+        doCheck = true;
+      };
+    };
+  };
+
   meta = {
     description = "Glycin loaders for several formats";
     homepage = "https://gitlab.gnome.org/GNOME/glycin";
