From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varia: 2025.10.14-1 -> 2026.3.27
Date: Tue, 21 Jul 2026 01:26:16 +0000
Message-ID: <544034.patch.f2363d3c3549@nixpkgs.nixlore.dev>
In-Reply-To: <544034@nixpkgs.nixlore.dev>
References: <544034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544034/commits/f2363d3c3549e3469e40115fe0b54765afbef679
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/varia/package.nix | 36 +++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/va/varia/package.nix b/pkgs/by-name/va/varia/package.nix
index 582ed8c48934..0a4b3a1e56bb 100644
--- a/pkgs/by-name/va/varia/package.nix
+++ b/pkgs/by-name/va/varia/package.nix
@@ -2,6 +2,8 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  makeWrapper,
+  appstream,
   aria2,
   meson,
   ninja,
@@ -11,18 +13,19 @@
   desktop-file-utils,
   libadwaita,
   ffmpeg,
+  p7zip,
+  deno,
 }:
-
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "varia";
-  version = "2025.10.14-1";
+  version = "2026.3.27";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "giantpinkrobots";
     repo = "varia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Spx9boNNeOXGr82uVKSpHCbimflKKjbjur+aKsNZFhY=";
+    hash = "sha256-9BH9LL7eSGtjYJKveiJTuC/kWFGmEjNU4qy6JEGpG/4=";
   };
 
   nativeBuildInputs = [
@@ -32,6 +35,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gobject-introspection
     wrapGAppsHook4
     desktop-file-utils
+    makeWrapper
+    appstream
   ];
 
   buildInputs = [
@@ -43,23 +48,32 @@ python3Packages.buildPythonApplication (finalAttrs: {
     aria2p
     yt-dlp
     emoji-country-flag
+    dbus-next
   ];
 
   postInstall = ''
     rm $out/bin/varia
-    mv $out/bin/varia-py.py $out/bin/varia
   '';
 
   dontWrapGApps = true;
 
-  # This replaces original varia wrapper
   preFixup = ''
-    makeWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}"
-      --add-flag "${lib.getExe aria2}"
-      --add-flag "${lib.getExe ffmpeg}"
-      --add-flag "NOSNAP"
-    )
+    makeWrapper "$out/bin/varia-py.py" "$out/bin/varia" \
+      ''${gappsWrapperArgs[@]} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          aria2
+          ffmpeg
+          p7zip
+          deno
+        ]
+      } \
+      --add-flags "${lib.getExe aria2}" \
+      --add-flags "${lib.getExe ffmpeg}" \
+      --add-flags "${lib.getExe p7zip}" \
+      --add-flags "deno" \
+      --add-flags "${lib.getExe deno}" \
+      --add-flags "NOSNAP"
   '';
 
   meta = {
