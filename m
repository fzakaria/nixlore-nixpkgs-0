From: "wakitzinho" <236054335+wakitzinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rufix: wrap binaries with runtime tools and GUI libs
Date: Fri, 04 Dec 2026 13:34:26 +0000
Message-ID: <597505.patch.b8de0d163030@nixpkgs.nixlore.dev>
In-Reply-To: <597505@nixpkgs.nixlore.dev>
References: <597505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597505/commits/b8de0d163030872dafd90766586a55316849c4f6
X-GitHub-Login: wakitzinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufix/package.nix | 74 ++++++++++++++++++++++++-------
 1 file changed, 57 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ru/rufix/package.nix b/pkgs/by-name/ru/rufix/package.nix
index ce6e85788ff3..5fc8e29e8207 100644
--- a/pkgs/by-name/ru/rufix/package.nix
+++ b/pkgs/by-name/ru/rufix/package.nix
@@ -20,23 +20,22 @@
   p7zip,
   wimlib,
   dosfstools,
+  util-linux,
+  parted,
+  systemd,
+  ntfs3g,
+  exfatprogs,
+  e2fsprogs,
+  udftools,
+  curl,
+  makeWrapper,
+  ms-sys,
+  syslinux,
+  grub2,
 }:
 
-rustPlatform.buildRustPackage {
-  pname = "rufix";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "LarpEnterprises";
-    repo = "rufix";
-    rev = "v${version}";
-    hash = "sha256-H49jFvA9/faK45AGhbvKwDlkzHoLp/Aoc6YnR7Yr8SE=";
-  };
-
-  cargoLock.lockFile = "${src}/Cargo.lock";
-
-  nativeBuildInputs = [ pkg-config cmake wayland-protocols ];
-  buildInputs = [
+let
+  guiLibs = [
     wayland
     libxkbcommon
     libxcb
@@ -49,6 +48,39 @@ rustPlatform.buildRustPackage {
     alsa-lib
     glib
   ];
+  runtimeTools = [
+    util-linux
+    parted
+    systemd
+    dosfstools
+    ntfs3g
+    exfatprogs
+    e2fsprogs
+    udftools
+    p7zip
+    cdrtools
+    wimlib
+    curl
+    ms-sys
+    syslinux
+    grub2
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rufix";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "LarpEnterprises";
+    repo = "rufix";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-H49jFvA9/faK45AGhbvKwDlkzHoLp/Aoc6YnR7Yr8SE=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+
+  nativeBuildInputs = [ pkg-config cmake wayland-protocols makeWrapper ];
+  buildInputs = guiLibs;
 
   nativeCheckInputs = [ cdrtools p7zip wimlib dosfstools ];
 
@@ -57,7 +89,15 @@ rustPlatform.buildRustPackage {
       $out/share/applications/rufix.desktop
     for size in 512 256 128 64 48 32; do
       install -Dm644 $src/packaging/appimage/icons/rufix-$size.png \
-        $out/share/icons/hicolor/\${size}x\${size}/apps/rufix.png
+        $out/share/icons/hicolor/''${size}x''${size}/apps/rufix.png
+    done
+  '';
+
+  postFixup = ''
+    for bin in rufix rufix-gui; do
+      wrapProgram $out/bin/$bin \
+        --prefix PATH : ${lib.makeBinPath runtimeTools} \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath guiLibs}
     done
   '';
 
@@ -69,4 +109,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "rufix";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
