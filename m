From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] alcom: 1.1.5 -> 1.1.6
Date: Thu, 25 Jun 2026 16:08:53 +0000
Message-ID: <535321.patch.98218b192493@nixpkgs.nixlore.dev>
In-Reply-To: <535321@nixpkgs.nixlore.dev>
References: <535321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535321/commits/98218b19249325b85b8d870ce901127616dacf29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c3ac859aa0bba60d1c2deeb31eac6b62f67be11)
---
 .../al/alcom/disable-updater-artifacts.patch        | 13 -------------
 pkgs/by-name/al/alcom/package.nix                   | 13 +++++--------
 2 files changed, 5 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/al/alcom/disable-updater-artifacts.patch

diff --git a/pkgs/by-name/al/alcom/disable-updater-artifacts.patch b/pkgs/by-name/al/alcom/disable-updater-artifacts.patch
deleted file mode 100644
index 17e739d312c6..000000000000
--- a/pkgs/by-name/al/alcom/disable-updater-artifacts.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/vrc-get-gui/Tauri.toml b/vrc-get-gui/Tauri.toml
-index cd180da8..66a81aa9 100644
---- a/vrc-get-gui/Tauri.toml
-+++ b/vrc-get-gui/Tauri.toml
-@@ -34,8 +34,6 @@ icon = [
- resources = []
- publisher = "anatawa12"
- 
--createUpdaterArtifacts = "v1Compatible"  # remove if ci # we do not generate updater artifacts in CI
--
- [[bundle.fileAssociations]]
- # note: for macOS we directory use info.plist for registering file association.
- description = "ALCOM Project Template"
diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index fb58e6d60d59..3a6fb61495a3 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -18,13 +18,13 @@
 }:
 let
   pname = "alcom";
-  version = "1.1.5";
+  version = "1.1.6";
 
   src = fetchFromGitHub {
     owner = "vrc-get";
     repo = "vrc-get";
     tag = "gui-v${version}";
-    hash = "sha256-xucU8nXskniHOiuwrtVoZM2FIKNKU45i4DNo6iLjZvM=";
+    hash = "sha256-TpVHE3e3dMdBOtPVKomKvg5tQf42QWik18k5oVD2Hms=";
   };
 
   subdir = "vrc-get-gui";
@@ -32,10 +32,6 @@ in
 rustPlatform.buildRustPackage {
   inherit pname version src;
 
-  patches = [
-    ./disable-updater-artifacts.patch
-  ];
-
   nativeBuildInputs = [
     cargo-about
     cargo-tauri.hook
@@ -55,13 +51,14 @@ rustPlatform.buildRustPackage {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-MeCx3BoEXckMZfecyBcwwVE8+6V9Di6ULkIhUvUFZIA=";
+  cargoHash = "sha256-J8vCr+B4J3ZqxkkNk+x0jr52qNJJYfBJe2oyLf0GLsc=";
+  buildFeatures = [ "no-self-updater" ];
   buildAndTestSubdir = subdir;
 
   npmDeps = fetchNpmDeps {
     inherit src;
     sourceRoot = "${src.name}/${subdir}";
-    hash = "sha256-snXOfAtanLPhQNo0mg/r8UUXJua2X+52t7+7QS1vOkI=";
+    hash = "sha256-VyA2c2659Kg1DjLmmtvSAivltdraSBNArIu1XGENGmQ=";
   };
   npmRoot = subdir;
 
