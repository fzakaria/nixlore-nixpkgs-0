From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] varia: 2025.10.14-1 -> 2026.3.27
Date: Tue, 14 Jul 2026 13:04:50 +0000
Message-ID: <541791.patch.dd885d6b9dd6@nixpkgs.nixlore.dev>
In-Reply-To: <541791@nixpkgs.nixlore.dev>
References: <541791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541791/commits/dd885d6b9dd67b2ba1831850bf8a8979194907b0
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/varia/package.nix | 42 +++++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/va/varia/package.nix b/pkgs/by-name/va/varia/package.nix
index 582ed8c48934..8c3e640daab6 100644
--- a/pkgs/by-name/va/varia/package.nix
+++ b/pkgs/by-name/va/varia/package.nix
@@ -2,6 +2,8 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  makeWrapper,
+  glib,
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
+    glib
   ];
 
   buildInputs = [
@@ -43,23 +48,38 @@ python3Packages.buildPythonApplication (finalAttrs: {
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
+  '';
+
+  postFixup = ''
+    if [ -d "$out/share/glib-2.0/schemas" ]; then
+      glib-compile-schemas "$out/share/glib-2.0/schemas"
+    fi
   '';
 
   meta = {
