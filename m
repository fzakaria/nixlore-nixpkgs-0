From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sdl3: add extraDefines option
Date: Wed, 02 Dec 2026 14:22:19 +0000
Message-ID: <596626.patch.1ee869ad9538@nixpkgs.nixlore.dev>
In-Reply-To: <596626@nixpkgs.nixlore.dev>
References: <596626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596626/commits/1ee869ad95384a06a5fa16abd03ac96bc89a0d92
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index be96ce27d666..a26e551142b4 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -59,6 +59,8 @@
   vulkanSupport ? true,
   waylandSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   x11Support ? !stdenv.hostPlatform.isAndroid && !stdenv.hostPlatform.isWindows,
+  # to enable private/undocumented features
+  extraDefines ? { },
 }:
 
 assert lib.assertMsg (
@@ -207,6 +209,10 @@ stdenv.mkDerivation (finalAttrs: {
     ))
   ];
 
+  env = lib.optionalAttrs (extraDefines != { }) {
+    NIX_CFLAGS_COMPILE = toString (lib.mapAttrsToList (n: v: "-D${n}=${toString v}") extraDefines);
+  };
+
   doCheck = true;
 
   postInstall = ''
