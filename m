From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnet: update 404ing src and homepage to use gitlab
Date: Sat, 20 Dec 2025 20:40:21 +0000
Message-ID: <472812.patch.4717f8720d64@nixpkgs.nixlore.dev>
In-Reply-To: <472812@nixpkgs.nixlore.dev>
References: <472812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472812/commits/4717f8720d64438eaa5f1930a8e79767e34b18dd
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnet/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gn/gnet/package.nix b/pkgs/by-name/gn/gnet/package.nix
index 24ec6440aa1e..4d79b18f4e47 100644
--- a/pkgs/by-name/gn/gnet/package.nix
+++ b/pkgs/by-name/gn/gnet/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   pkg-config,
   autoconf,
   automake,
@@ -12,11 +12,13 @@
 stdenv.mkDerivation rec {
   pname = "gnet";
   version = "2.0.8";
-  src = fetchFromGitHub {
-    owner = "GNOME";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "Archive";
     repo = "gnet";
     rev = "GNET_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "1cy78kglzi235md964ikvm0rg801bx0yk9ya8zavndjnaarzqq87";
+    hash = "sha256-B2H8s1JWNrvVR8qn6UFfAaCXQd0zEpNaLUPET99Ex7M=";
   };
 
   nativeBuildInputs = [
@@ -33,7 +35,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Network library, written in C, object-oriented, and built upon GLib";
-    homepage = "https://developer.gnome.org/gnet/";
+    homepage = "https://gitlab.gnome.org/Archive/gnet";
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ pSub ];
