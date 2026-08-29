From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uzdoom: cleanup
Date: Sat, 29 Aug 2026 01:03:40 +0000
Message-ID: <557571.patch.13f38d2c8194@nixpkgs.nixlore.dev>
In-Reply-To: <557571@nixpkgs.nixlore.dev>
References: <557571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557571/commits/13f38d2c819447f9ec7dcf4a4cd1e43e21db8fe0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uz/uzdoom/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index 8cfbfe7f9fe7..543fdfbb5ab7 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -9,17 +9,17 @@
   libsndfile,
   libvpx,
   libwebp,
+  libx11,
   makeWrapper,
+  moltenvk,
   mpg123,
   ninja,
   openal,
   pkg-config,
   python3,
   sdl2-compat,
-  vulkan-loader,
-  moltenvk,
   vulkan-headers,
-  libx11,
+  vulkan-loader,
   zlib,
 }:
 
@@ -27,8 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "uzdoom";
   version = "5.0.0";
 
-  strictDeps = true;
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "UZDoom";
@@ -39,6 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "doc" ];
 
+  postPatch = ''
+    substituteInPlace cmake/UpdateRevision.cmake \
+      --replace-fail "unknown" "${finalAttrs.src.tag}"
+  '';
+
   nativeBuildInputs = [
     cmake
     makeWrapper
@@ -66,11 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
   ];
 
-  postPatch = ''
-    substituteInPlace cmake/UpdateRevision.cmake \
-      --replace-fail "unknown" "${finalAttrs.src.tag}"
-  '';
-
   cmakeFlags = [
     (lib.cmakeBool "DYN_OPENAL" false)
   ]
@@ -108,19 +108,19 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://zdoom.org";
-    changelog = "https://github.com/UZDoom/UZDoom/releases/tag/${finalAttrs.version}";
     description = "Modern, feature-rich source port for the classic game DOOM";
-    mainProgram = "uzdoom";
     longDescription = ''
       UZDoom is a feature centric port for all Doom engine games, based on
       GZDoom, adding an advanced renderer and powerful scripting capabilities
     '';
+    homepage = "https://zdoom.org";
+    changelog = "https://github.com/UZDoom/UZDoom/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [
       Gliczy
       keenanweaver
     ];
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "uzdoom";
   };
 })
