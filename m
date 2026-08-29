From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vanillatd: 0-unstable-2024-06-27 -> 0-unstable-2026-07-16
Date: Sat, 29 Aug 2026 22:12:40 +0000
Message-ID: <557836.patch.1d39ccfe85b0@nixpkgs.nixlore.dev>
In-Reply-To: <557836@nixpkgs.nixlore.dev>
References: <557836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557836/commits/1d39ccfe85b09fb6e80aac9938deb0c2ad157e45
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Remove format-security workarounds (not needed since
  https://github.com/TheAssemblyArmada/Vanilla-Conquer/pull/1026)

Changelog: https://github.com/TheAssemblyArmada/Vanilla-Conquer/compare/ebc8083d5d149f98abc20f460a512a2d16fdc59f...ce83b59edd99cccac6cebaae054ca04962c744b7
---
 pkgs/by-name/va/vanillatd/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index 97d9f0f25e02..b26f6fe4606f 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -33,18 +33,15 @@ assert lib.assertOneOf "appName" appName [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = appName;
-  version = "0-unstable-2024-06-27";
+  version = "0-unstable-2026-07-16";
 
   src = fetchFromGitHub {
     owner = "TheAssemblyArmada";
     repo = "Vanilla-Conquer";
-    # FIXME: This version has format-security
-    rev = "ebc8083d5d149f98abc20f460a512a2d16fdc59f";
-    hash = "sha256-iUF9UFc0FMvOwLkGqSyLYGy5E8YqNySqDp5VVUa+u4o=";
+    rev = "ce83b59edd99cccac6cebaae054ca04962c744b7";
+    hash = "sha256-jjiqW3J1XQr4+cNd86yXO0dFpt5VEKmxtMywBjTceTc=";
 
   };
-  # TODO: Remove this. Just add this flag to ignore the format-security error temporarily.
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
 
   buildInputs = [
     SDL2
