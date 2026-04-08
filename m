From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: 1.20.3 -> 1.20.4
Date: Wed, 08 Apr 2026 17:19:56 +0000
Message-ID: <508008.patch.d1c83c6edebd@nixpkgs.nixlore.dev>
In-Reply-To: <508008@nixpkgs.nixlore.dev>
References: <508008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508008/commits/d1c83c6edebd1f2feed32966ddbc4853620cc298
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca08ede44d3e712d720448126aef3161191660de)
---
 .../libraries/xdg-desktop-portal/default.nix   | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index e10756567ff0..9bc9c7610f74 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchFromGitLab,
   flatpak,
   fuse3,
   bubblewrap,
@@ -32,9 +33,19 @@
   enableSystemd ? true,
 }:
 
+let
+  # Update this revision when updating this package, found in https://github.com/flatpak/xdg-desktop-portal/blob/master/subprojects/libglnx.wrap
+  libglnxSrc = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "libglnx";
+    rev = "ccea836b799256420788c463a638ded0636b1632";
+    hash = "sha256-H8Bg9QCSkt/aBOaHLyHYC2ei6OU7UpcLq8zLurkYOuA=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal";
-  version = "1.20.3";
+  version = "1.20.4";
 
   outputs = [
     "out"
@@ -45,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "flatpak";
     repo = "xdg-desktop-portal";
     tag = finalAttrs.version;
-    hash = "sha256-ntTGEsk8GlXkp3i9RtF+T7jqnNdL2GVbu05d68WVTYc=";
+    hash = "sha256-wLQgJsVicOb8G7M5Qwd+t90UgNYTD04bZ5Ki85Alr1w=";
   };
 
   patches = [
@@ -144,6 +155,9 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   postPatch = ''
+    mkdir -p subprojects/libglnx
+    cp -r ${libglnxSrc}/* subprojects/libglnx/
+
     # until/unless bubblewrap ships a pkg-config file, meson has no way to find it when cross-compiling.
     substituteInPlace meson.build \
       --replace-fail "find_program('bwrap'"  "find_program('${lib.getExe bubblewrap}'"
