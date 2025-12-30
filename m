From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vgmplay-libvgm: 0.51.1-unstable-2025-11-15 -> 0.51.1-unstable-2025-12-29, fix config lookup
Date: Tue, 30 Dec 2025 12:41:35 +0000
Message-ID: <475300.patch.e0eb73905c66@nixpkgs.nixlore.dev>
In-Reply-To: <475300@nixpkgs.nixlore.dev>
References: <475300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475300/commits/e0eb73905c66f1e3f3562e327045bc77d849c38e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to be bundled with libvgm bump.
---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index cd92f44f6276..0acc311418e5 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.51.1-unstable-2025-11-15";
+  version = "0.51.1-unstable-2025-12-29";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "5b2e6b7d978d2de060b4840929e64c5bb239bfe2";
-    hash = "sha256-wgi1PofdPG5JU4cYrTw7mIJKT8gxy6PTKBbiTd7wlpQ=";
+    rev = "41877bac91d98be221b7a4c5c9d42f0869e25389";
+    hash = "sha256-5NdzeYrXgwI4avymtrZgE4qfEm+mpSa4ektY3bPj6sM=";
   };
 
   nativeBuildInputs = [
@@ -32,6 +32,10 @@ stdenv.mkDerivation {
     inih
   ];
 
+  # https://github.com/ValleyBell/vgmplay-libvgm/issues/9
+  # Leftover that's still in use, missing documentation & integration into CMake script rn
+  env.NIX_CFLAGS_COMPILE = "-DSHARE_PREFIX=\"${placeholder "out"}\"";
+
   postInstall = ''
     install -Dm644 ../VGMPlay.ini $out/share/vgmplay/VGMPlay.ini
   '';
