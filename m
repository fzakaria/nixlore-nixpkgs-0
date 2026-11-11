From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libopenshot: 0.7.0-unstable-2026-07-22 -> 1.1.1
Date: Wed, 11 Nov 2026 14:34:52 +0000
Message-ID: <586749.patch.4f182bb891ac@nixpkgs.nixlore.dev>
In-Reply-To: <586749@nixpkgs.nixlore.dev>
References: <586749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586749/commits/4f182bb891ace8ce679c627a7f80d93fa92267c8
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OpenShot/libopenshot/releases/tag/v1.1.1

Drop the Darwin patch: upstream now links `ImageMagick::MagickCore` itself when the target exists. The package still needs the C++20 and `lerp` fixes, which 1.1.1 does not contain.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../li/libopenshot/0001-link-magickcore.diff      | 12 ------------
 pkgs/by-name/li/libopenshot/package.nix           | 15 +++++----------
 2 files changed, 5 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/li/libopenshot/0001-link-magickcore.diff

diff --git a/pkgs/by-name/li/libopenshot/0001-link-magickcore.diff b/pkgs/by-name/li/libopenshot/0001-link-magickcore.diff
deleted file mode 100644
index e5055d3f3089..000000000000
--- a/pkgs/by-name/li/libopenshot/0001-link-magickcore.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -Naur source/src/CMakeLists.txt source-new/src/CMakeLists.txt
---- source/src/CMakeLists.txt	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/src/CMakeLists.txt	2023-11-30 09:39:45.442332463 -0300
-@@ -231,7 +231,7 @@
-     target_compile_definitions(openshot PUBLIC USE_IMAGEMAGICK=1)
- 
-     # Link with ImageMagick library
--    target_link_libraries(openshot PUBLIC ImageMagick::Magick++)
-+    target_link_libraries(openshot PUBLIC ImageMagick::Magick++ ImageMagick::MagickCore)
- 
-     set(HAVE_IMAGEMAGICK TRUE CACHE BOOL "Building with ImageMagick support" FORCE)
-     mark_as_advanced(HAVE_IMAGEMAGICK)
diff --git a/pkgs/by-name/li/libopenshot/package.nix b/pkgs/by-name/li/libopenshot/package.nix
index c35c3af5f24a..681ac667ee60 100644
--- a/pkgs/by-name/li/libopenshot/package.nix
+++ b/pkgs/by-name/li/libopenshot/package.nix
@@ -29,20 +29,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopenshot";
-  version = "0.7.0-unstable-2026-07-22";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "OpenShot";
     repo = "libopenshot";
-    rev = "eac81cf91555438c54fbadef7fdd05bf803f26ee";
-    hash = "sha256-XeEXvKi5O/0J6rEc8rZs4+x/ImF4X0GFw/dOWn9HCCQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OSyBuvprhkGMfpSeEPR7FccBgb+9y0jCuNDrAXhs/0M=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Darwin requires both Magick++ and MagickCore for a successful linkage
-    ./0001-link-magickcore.diff
-  ];
-
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "set(CMAKE_CXX_STANDARD 17)" "set(CMAKE_CXX_STANDARD 20)"
@@ -106,12 +101,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit libopenshot-audio;
-    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     homepage = "http://openshot.org/";
-    changelog = "https://github.com/OpenShot/libopenshot/releases";
+    changelog = "https://github.com/OpenShot/libopenshot/releases/tag/v${finalAttrs.version}";
     description = "Free, open-source video editor library";
     longDescription = ''
       OpenShot Library (libopenshot) is an open-source project dedicated to
