From: "Guruk13" <marwane.elaouni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Weston: 14.0.1 -> 14.0.2 https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/1732
Date: Thu, 18 Dec 2025 16:52:18 +0000
Message-ID: <472104.patch.0f08b68a6af5@nixpkgs.nixlore.dev>
In-Reply-To: <472104@nixpkgs.nixlore.dev>
References: <472104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472104/commits/0f08b68a6af5abe5faede24f9676c21d13b48e47
X-GitHub-Login: Guruk13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weston/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
index 4096661b660f..d27616cc55cd 100644
--- a/pkgs/by-name/we/weston/package.nix
+++ b/pkgs/by-name/we/weston/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch2,
   meson,
   ninja,
   pkg-config,
@@ -49,22 +48,13 @@
 
 stdenv.mkDerivation rec {
   pname = "weston";
-  version = "14.0.1";
+  version = "14.0.2";
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/wayland/weston/-/releases/${version}/downloads/weston-${version}.tar.xz";
-    hash = "sha256-qBUFBbEmpZ33gf6MMMjm+H2nAT4XkDnrhEpbu8x8ebM=";
+    hash = "sha256-tHIWs1MNp20Co6GsvxhGqc1B0kyqhkSPnEb3jyC24Kw=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # vnc: Allow neatvnc in version 0.9.0
-      # https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/1649
-      url = "https://gitlab.freedesktop.org/wayland/weston/-/commit/b4386289d614f26e89e1c6eb17e048826e925ed1.patch";
-      hash = "sha256-mkIOup44C9Kp42tFMXz8Sis4URmPi4t605MQG672nJU=";
-    })
-  ];
-
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
     meson
