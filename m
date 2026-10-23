From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] speed-dreams: libpng12 -> libpng
Date: Fri, 23 Oct 2026 15:32:33 +0000
Message-ID: <577920.patch.ef193fe3f8f6@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/ef193fe3f8f6dbe4d6cfe4354aaeca5609ace5af
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- built and ran on `x86_64-linux`
- doesn't actually want a pin on `libpng12`:
  - upstream docs seem to request `libpng` 1.6 now
  - they build their appimage with that.
  - `packaging/3rdParty-devel/thirdpartydefinitions.cmake` requests `libpng` 1.6.43
---
 pkgs/by-name/sp/speed-dreams/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index 46d8de4ffe87..8072d837b500 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -19,7 +19,7 @@
   libxxf86vm,
   openscenegraph,
   expat,
-  libpng12,
+  libpng,
   zlib,
   bash,
   SDL2,
@@ -59,7 +59,7 @@ let
     libxxf86vm
     openscenegraph
     expat
-    libpng12
+    libpng
     zlib
     SDL2
     SDL2_mixer
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libpng12
+    libpng
     libx11
     plib
     openal
