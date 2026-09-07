From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ludusavi: fix darwin build
Date: Mon, 07 Sep 2026 22:06:46 +0000
Message-ID: <561055.patch.33dc2f664a10@nixpkgs.nixlore.dev>
In-Reply-To: <561055@nixpkgs.nixlore.dev>
References: <561055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561055/commits/33dc2f664a1029b59f0ead1e2d393baf3752c81a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/lu/ludusavi/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index fa2311bdfe59..589720019447 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  desktopToDarwinBundle,
   installShellFiles,
   cmake,
   pkg-config,
@@ -44,22 +45,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
     pkg-config
     makeWrapper
-    wrapGAppsHook3
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
 
   buildInputs = [
-    gtk3
     bzip2
-    glib
     sqlite
     zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+    glib
   ];
 
   postInstall = ''
     install -Dm644 assets/linux/com.mtkennerly.ludusavi.metainfo.xml -t \
       "$out/share/metainfo/"
+  ''
+  # desktopToDarwinBundle upscales any PNG it finds instead of rasterizing the SVG
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 assets/icon.png \
       "$out/share/icons/hicolor/64x64/apps/com.mtkennerly.ludusavi.png"
+  ''
+  + ''
     install -Dm644 assets/icon.svg \
       "$out/share/icons/hicolor/scalable/apps/com.mtkennerly.ludusavi.svg"
     install -Dm644 "assets/linux/com.mtkennerly.ludusavi.desktop" -t "$out/share/applications/"
@@ -85,8 +94,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         libxcb
       ];
     in
-    ''
+    lib.optionalString stdenv.hostPlatform.isLinux ''
       patchelf --add-rpath "${libPath}" "$out/bin/ludusavi"
+    ''
+    + ''
       wrapProgram $out/bin/ludusavi --prefix PATH : ${lib.makeBinPath [ rclone ]} "''${gappsWrapperArgs[@]}"
     '';
 
@@ -100,5 +111,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       megheaiulian
     ];
     mainProgram = "ludusavi";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
