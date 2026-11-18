From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-desktop-portal-umbriel: 0-unstable-2026-10-14 -> 0-unstable-2026-11-18
Date: Wed, 18 Nov 2026 18:03:26 +0000
Message-ID: <590014.patch.4347f4eafac1@nixpkgs.nixlore.dev>
In-Reply-To: <590014@nixpkgs.nixlore.dev>
References: <590014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590014/commits/4347f4eafac1cacf8c6b95b8fdcf1adb17ea7a41
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xd/xdg-desktop-portal-umbriel/package.nix | 32 ++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
index 34f9c3ac3a7c..38affededb95 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
@@ -16,12 +16,22 @@
   cairo,
   tomlplusplus,
   nlohmann_json,
-  gtk4,
+  libglvnd,
+  libxkbcommon,
+  freetype,
+  fontconfig,
+  pango,
+  harfbuzz,
+  glib,
+  stb,
+  libei,
+  dbus,
+  autoAddDriverRunpath,
   unstableGitUpdater,
 }:
 stdenv.mkDerivation {
   pname = "xdg-desktop-portal-umbriel";
-  version = "0-unstable-2026-10-14";
+  version = "0-unstable-2026-11-18";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -30,8 +40,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "xdg-desktop-portal-umbriel";
     # No tagged releases yet
-    rev = "5d16415264fa5ae86a110db5d172ca05edb43cf6";
-    hash = "sha256-4Y93egV/VYybIJ6D6tHEgbOzn2gtWxHRIyomOx5Gc/4=";
+    rev = "32b8ee4ff0675c3f819c13b3f4b8651c1b887a43";
+    hash = "sha256-7VbiRCkqW8buIC7YXzWHnoS0w4qVUwbxlcsrA2OsvUU=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +49,7 @@ stdenv.mkDerivation {
     ninja
     pkg-config
     wayland-scanner
+    autoAddDriverRunpath
   ];
 
   buildInputs = [
@@ -52,11 +63,22 @@ stdenv.mkDerivation {
     cairo
     tomlplusplus
     nlohmann_json
-    gtk4
+    libglvnd
+    libxkbcommon
+    freetype
+    fontconfig
+    pango
+    harfbuzz
+    glib
+    stb
   ];
 
   mesonBuildType = "release";
 
+  doCheck = true;
+  checkInputs = [ libei ];
+  nativeCheckInputs = [ dbus ];
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
