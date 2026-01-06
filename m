From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] anki: update links to the nixpkgs' source
Date: Tue, 06 Jan 2026 09:19:01 +0000
Message-ID: <477394.patch.c2cae079b235@nixpkgs.nixlore.dev>
In-Reply-To: <477394@nixpkgs.nixlore.dev>
References: <477394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477394/commits/c2cae079b2358a83300a66f0fb341c8f926fc629
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/with-addons.nix           |  8 ++++----
 pkgs/by-name/du/duckstation/package.nix        | 18 +++++++++---------
 pkgs/by-name/du/duckstation/sources.json       | 10 +++++-----
 pkgs/by-name/ko/koto/package.nix               |  6 +++---
 pkgs/by-name/li/libtracefs/package.nix         |  4 ++--
 .../python-modules/chromadb/default.nix        |  4 ++++
 6 files changed, 27 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/an/anki/with-addons.nix b/pkgs/by-name/an/anki/with-addons.nix
index f7fae980349a..f86018341fb4 100644
--- a/pkgs/by-name/an/anki/with-addons.nix
+++ b/pkgs/by-name/an/anki/with-addons.nix
@@ -64,8 +64,8 @@ let
             dialog,
             "NixOS Info",
             ("These add-ons are managed by NixOS.<br>"
-             "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/games/anki/with-addons.nix'>"
-             "github.com/NixOS/nixpkgs/tree/master/pkgs/games/anki/with-addons.nix</a>")
+             "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix'>"
+             "github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix</a>")
           )
 
         def addon_tried_to_write_config(module: str, conf: dict) -> None:
@@ -73,8 +73,8 @@ let
             QMessageBox.Icon.Warning,
             "NixOS Info",
             (f"The add-on module: \"{module}\" tried to update its config.<br>"
-              "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/games/anki/with-addons.nix'>"
-              "github.com/NixOS/nixpkgs/tree/master/pkgs/games/anki/with-addons.nix</a>"
+              "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix'>"
+              "github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix</a>"
               " for how to configure add-ons managed by NixOS.")
           )
           message_box.setDetailedText(json.dumps(conf))
diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index ab163f0839af..78bcb84cbf50 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -28,7 +28,7 @@
   spirv-cross,
   udev,
   libbacktrace,
-  ffmpeg_8-headless,
+  ffmpeg-headless,
   cubeb,
   fetchurl,
   zip,
@@ -61,14 +61,14 @@ let
 
   linuxDrv = llvmPackages.stdenv.mkDerivation (finalAttrs: {
     pname = "duckstation";
-    version = "0.1-10339";
+    version = "0.1-10413";
 
     src = fetchFromGitHub {
       owner = "stenzek";
       repo = "duckstation";
       tag = "v${finalAttrs.version}";
       deepClone = true;
-      hash = "sha256-U/RYyXazuu5qTMC+q4r8oGJN0vMaVBONRk0STcSJl9A=";
+      hash = "sha256-ytJ0vaXXbbgSmZ42gQPlQY7p30hz7hx/+09TSvCKyEg=";
 
       postFetch = ''
         cd $out
@@ -255,7 +255,7 @@ let
       qt6.qtbase
       udev
       libbacktrace
-      ffmpeg_8-headless
+      ffmpeg-headless
       cubeb
     ]
     ++ [
@@ -270,12 +270,12 @@ let
       mkdir -p $out/{lib,bin,share/{applications,icons/hicolor/512x512/apps}}
       cp -r bin $out/lib/duckstation
       ln -s $out/lib/duckstation/duckstation-qt $out/bin/duckstation-qt
-      ln -s $out/lib/duckstation/resources/org.duckstation.DuckStation.desktop \
-            $out/share/applications
-      ln -s $out/lib/duckstation/resources/org.duckstation.DuckStation.png \
-            $out/share/icons/hicolor/512x512/apps
 
       pushd ..
+      install -Dm644 scripts/packaging/org.duckstation.DuckStation.desktop \
+        -t $out/share/applications
+      install -Dm644 scripts/packaging/org.duckstation.DuckStation.png \
+        -t $out/share/icons/hicolor/512x512/apps
       install -Dm644 LICENSE -t $out/share/doc/duckstation
       install -Dm644 README.* -t $out/share/doc/duckstation
       install -Dm644 CONTRIBUTORS.md -t $out/share/doc/duckstation
@@ -287,7 +287,7 @@ let
     qtWrapperArgs = [
       "--prefix LD_LIBRARY_PATH : ${
         (lib.makeLibraryPath [
-          ffmpeg_8-headless
+          ffmpeg-headless
           finalAttrs.vendorShaderc
         ])
       }"
diff --git a/pkgs/by-name/du/duckstation/sources.json b/pkgs/by-name/du/duckstation/sources.json
index e4d32663319b..ced0c94438c6 100644
--- a/pkgs/by-name/du/duckstation/sources.json
+++ b/pkgs/by-name/du/duckstation/sources.json
@@ -1,7 +1,7 @@
 {
   "duckstation": {
-    "version": "0.1-10339",
-    "hash_darwin": "sha256-azs9Bqba2ymAQkGDtHOHFcCVUZAEo/0VcnHn6Gx/KXo="
+    "version": "0.1-10413",
+    "hash_darwin": "sha256-TGXLpbTFkrFQ42LpRx0TKBsbdIRuYtseR+v3W/t9M10="
   },
   "discord_rpc": {
     "rev": "cc59d26d1d628fbd6527aac0ac1d6301f4978b92",
@@ -12,8 +12,8 @@
     "hash": "sha256-7PVrpS69pI5mi4aM1eNTAzZCMq6vuVl3mhTrc4U942w="
   },
   "chtdb": {
-    "date": "2025-12-05",
-    "rev": "df56dfb2f74e0d2a8274a072d8566cf347a723b4",
-    "hash": "sha256-sIC76+19NAA7ycDEaj6przGEyqTny7c9JIh3523rBMY="
+    "date": "2025-12-31",
+    "rev": "696e985e027d8d43a84c65bd349802dfe0944674",
+    "hash": "sha256-4t0x0YYp7rURBqVWyMZpnOATpIYoILQagyMASaSWKWM="
   }
 }
diff --git a/pkgs/by-name/ko/koto/package.nix b/pkgs/by-name/ko/koto/package.nix
index 3c9cf26a59eb..0020b4b41a50 100644
--- a/pkgs/by-name/ko/koto/package.nix
+++ b/pkgs/by-name/ko/koto/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "koto";
-  version = "0.16.0";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "koto-lang";
     repo = "koto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KdwKJ0ZKKHU+Fe/TTIITHOyRH9uoJ3LU3qXqUwpJI6g=";
+    hash = "sha256-47eDSohLH/cMmMwjUENNeT5danpgMKLPEMzEUACrpiY=";
   };
 
-  cargoHash = "sha256-5uWCpTnGbqoogOxSD2GcXMjQpoYIp1GfB9k4bd+Easc=";
+  cargoHash = "sha256-mQxPwU/f7/AastJmGBZOAxGKaZBWTQUkb2KIuC6MSfE=";
 
   postPatch = ''
     tomlq -ti 'del(.bench)' crates/koto/Cargo.toml
diff --git a/pkgs/by-name/li/libtracefs/package.nix b/pkgs/by-name/li/libtracefs/package.nix
index b7643f0dfc97..e5a15e3fc481 100644
--- a/pkgs/by-name/li/libtracefs/package.nix
+++ b/pkgs/by-name/li/libtracefs/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libtracefs";
-  version = "1.8.2";
+  version = "1.8.3";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/libs/libtrace/libtracefs.git/snapshot/libtracefs-libtracefs-${version}.tar.gz";
-    hash = "sha256-rpZUa34HMnDMSsGGwtOriEEHDfnW8emRSHZxzRkY3c4=";
+    hash = "sha256-uN4alsOmj7IFUL2IJSHbgBiztv2Sq0+MktQiRByvhK0=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 4b5154187665..ae5cc6d03206 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchurl,
+  pythonAtLeast,
 
   # build inputs
   cargo,
@@ -77,6 +78,9 @@ buildPythonPackage rec {
     hash = "sha256-1saQEMaGuhXT+3bSlxl7yCXYptsOiYh3Uyn4Izn5Q4M=";
   };
 
+  # https://github.com/chroma-core/chroma/issues/5996
+  disabled = pythonAtLeast "3.14";
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     hash = "sha256-zqE3NhTYrHol5Y6/CRMPQeq43Wo+ofic9SrMLqyJJPs=";
