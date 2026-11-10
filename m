From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] annot: fix build with system oniguruma
Date: Tue, 10 Nov 2026 16:10:14 +0000
Message-ID: <586215.patch.120f82e58391@nixpkgs.nixlore.dev>
In-Reply-To: <586215@nixpkgs.nixlore.dev>
References: <586215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586215/commits/120f82e583919413d0ecf91ac4b35b2a554e67de
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/annot/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/an/annot/package.nix b/pkgs/by-name/an/annot/package.nix
index b8312713ca2b..a87d3ac5b015 100644
--- a/pkgs/by-name/an/annot/package.nix
+++ b/pkgs/by-name/an/annot/package.nix
@@ -18,6 +18,7 @@
   jujutsu,
 
   libsoup_3,
+  oniguruma,
   openssl,
   webkitgtk_4_1,
 
@@ -60,9 +61,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpm_10
     nodejs
     cargo-tauri.hook
+    pkg-config
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    pkg-config
     wrapGAppsHook3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -74,15 +75,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     jujutsu
   ];
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      libsoup_3
-      openssl
-      webkitgtk_4_1
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      openssl
-    ];
+  buildInputs = [
+    oniguruma
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libsoup_3
+    openssl
+    webkitgtk_4_1
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    openssl
+  ];
 
   # pnpmConfigHook runs with --ignore-scripts, so the postinstall that copies
   # Excalidraw fonts from node_modules into static/ must be run manually.
