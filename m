From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wiiuse: modernize
Date: Mon, 05 Oct 2026 13:48:10 +0000
Message-ID: <570520.patch.41f3b5bcbda2@nixpkgs.nixlore.dev>
In-Reply-To: <570520@nixpkgs.nixlore.dev>
References: <570520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570520/commits/41f3b5bcbda231ca3fd8fa4a91508656b4ce9cc9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiiuse/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wi/wiiuse/package.nix b/pkgs/by-name/wi/wiiuse/package.nix
index fdae0cbe3331..8b6cb9ad0847 100644
--- a/pkgs/by-name/wi/wiiuse/package.nix
+++ b/pkgs/by-name/wi/wiiuse/package.nix
@@ -4,17 +4,21 @@
   fetchFromGitHub,
   cmake,
   bluez,
+  nix-update-script,
 }:
-stdenv.mkDerivation (finalAttrs: {
 
+stdenv.mkDerivation (finalAttrs: {
   pname = "wiiuse";
   version = "0.15.7";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "wiiuse";
     repo = "wiiuse";
-    rev = finalAttrs.version;
-    sha256 = "sha256-kB/iGzpO9lin3bTDlXBwZEdEg5UOivU1mnWDj/E44k4=";
+    tag = finalAttrs.version;
+    hash = "sha256-kB/iGzpO9lin3bTDlXBwZEdEg5UOivU1mnWDj/E44k4=";
   };
 
   outputs = [
@@ -26,14 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ bluez ];
-
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ bluez ];
 
   cmakeFlags = [
-    "-DBUILD_EXAMPLE_SDL=OFF"
-  ]
-  ++ [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+    (lib.cmakeBool "BUILD_EXAMPLE_SDL" false)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
 
   # On Darwin (and Windows), upstream's CMakeLists.txt forcibly overrides
   # CMAKE_INSTALL_LIBDIR to "lib", ignoring the value passed by the cmake
@@ -44,11 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/lib/libwiiuse* $lib/lib/
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Feature complete cross-platform Wii Remote access library";
-    mainProgram = "wiiuseexample";
-    license = lib.licenses.gpl3Plus;
     homepage = "https://github.com/wiiuse/wiiuse";
-    platforms = with lib.platforms; unix;
+    changelog = "https://github.com/wiiuse/wiiuse/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    mainProgram = "wiiuseexample";
   };
 })
