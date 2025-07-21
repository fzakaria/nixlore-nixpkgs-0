From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracy-wayland: drop darwin as supported platform
Date: Mon, 21 Jul 2025 16:57:45 +0000
Message-ID: <427199.patch.ec9a3de2c1d2@nixpkgs.nixlore.dev>
In-Reply-To: <427199@nixpkgs.nixlore.dev>
References: <427199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427199/commits/ec9a3de2c1d2398805e2d5edda4ab5ddf3a9d4c2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland support is only possible on Linux. Instead of the assert, which
can't be caught by CI properly, do this via the list of supported
platforms in meta.platforms. This works much better for CI.

I did not touch the `withGtkFileSelector` assert, because it doesn't
trigger in CI - it only does when overriding this argument manually.
---
 pkgs/by-name/tr/tracy/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index 61cae96e1104..53fa8b8ae269 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -25,7 +25,6 @@
 }:
 
 assert withGtkFileSelector -> stdenv.hostPlatform.isLinux;
-assert withWayland -> stdenv.hostPlatform.isLinux;
 
 stdenv.mkDerivation rec {
   pname = if withWayland then "tracy-wayland" else "tracy-glfw";
@@ -130,6 +129,6 @@ stdenv.mkDerivation rec {
       mpickering
       nagisa
     ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.linux ++ lib.optionals (!withWayland) platforms.darwin;
   };
 }
