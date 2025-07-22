From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracy-wayland: drop darwin as supported platform
Date: Tue, 22 Jul 2025 06:22:03 +0000
Message-ID: <427345.patch.2eaa9df17cff@nixpkgs.nixlore.dev>
In-Reply-To: <427345@nixpkgs.nixlore.dev>
References: <427345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427345/commits/2eaa9df17cff423b9b3df6ddaa8da477f83c528d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland support is only possible on Linux. Instead of the assert, which
can't be caught by CI properly, do this via the list of supported
platforms in meta.platforms. This works much better for CI.

I did not touch the `withGtkFileSelector` assert, because it doesn't
trigger in CI - it only does when overriding this argument manually.

(cherry picked from commit ec9a3de2c1d2398805e2d5edda4ab5ddf3a9d4c2)
---
 pkgs/by-name/tr/tracy/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index 2fcf417165a0..1392f50d16ed 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -25,7 +25,6 @@
 }:
 
 assert withGtkFileSelector -> stdenv.hostPlatform.isLinux;
-assert withWayland -> stdenv.hostPlatform.isLinux;
 
 stdenv.mkDerivation rec {
   pname = if withWayland then "tracy-wayland" else "tracy-glfw";
@@ -131,6 +130,6 @@ stdenv.mkDerivation rec {
       nagisa
       paveloom
     ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.linux ++ lib.optionals (!withWayland) platforms.darwin;
   };
 }
