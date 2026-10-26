From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rayburst: 4.0.1 -> 4.1.1
Date: Mon, 26 Oct 2026 03:31:14 +0000
Message-ID: <579071.patch.f564aa6b75de@nixpkgs.nixlore.dev>
In-Reply-To: <579071@nixpkgs.nixlore.dev>
References: <579071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579071/commits/f564aa6b75decaa0d2109b2f8bd2e276aa478b2b
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayburst/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 055347d67d55..49cb5938f03b 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -11,6 +11,7 @@
   pkg-config,
   jq,
   moreutils,
+  autoPatchelfHook,
   glib-networking,
   openssl,
   webkitgtk_4_1,
@@ -26,16 +27,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rayburst";
-  version = "4.0.1";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "AnInsomniacy";
     repo = "rayburst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ViMwZA3HsouYH7bV5BWPuNrOxT1ySfOruBRIyPrasgw=";
+    hash = "sha256-dQGkY681vsPzeKK6a1bUY89Me6WLQqPs6vdlOrl9TMk=";
   };
 
-  cargoHash = "sha256-5OkOO9jnI9/CSGN7Bsmbe7S5MGfAPWBGYz1PPYzHWm0=";
+  cargoHash = "sha256-2OwbO27u4faulirN6k/mzyoVhhTG3xZ8lbHjBLSXtpE=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
@@ -44,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       src
       ;
     inherit pnpm;
-    hash = "sha256-zFV87FMMtJQXcus3p0OQDUQ1yVgJ0RgN2EangBw6Y1s=";
+    hash = "sha256-uSS4R3X8SsWoyJn87rcJ1dhDdG0r0Sebn3Q+95RabCE=";
     fetcherVersion = 4;
   };
 
@@ -59,7 +60,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     jq
     moreutils
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+    wrapGAppsHook4
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ actool ];
 
   # we don't want to wrap aria2c
@@ -70,8 +74,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     webkitgtk_4_1
     libayatana-appindicator
+    # the bundled aria2-next binary links libstdc++/libgcc_s dynamically
+    stdenv.cc.cc.lib
   ];
 
+  # `libappindicator-sys` dlopen()s the tray library from the executable, but
+  # it has no DT_NEEDED entry, so autoPatchelfHook cannot discover it.
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [ libayatana-appindicator ];
+
   __structuredAttrs = true;
 
   cargoRoot = "src-tauri";
@@ -95,11 +105,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libayatana-appindicator
-        ]
-      }
       --suffix PATH : ${
         lib.makeBinPath [
           desktop-file-utils
@@ -107,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         ]
       }
       # Tricky way to make the protocol handler desktop file point to the wrapper
-      --set-default APPIMAGE rayburst
+      --set APPIMAGE "$out/bin/rayburst"
     )
     wrapGApp $out/bin/rayburst
   '';
