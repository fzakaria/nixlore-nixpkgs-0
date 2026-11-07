From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher-unwrapped: fix build with sys libs
Date: Sat, 07 Nov 2026 22:46:29 +0000
Message-ID: <584728.patch.0cf8bbaeaba2@nixpkgs.nixlore.dev>
In-Reply-To: <584728@nixpkgs.nixlore.dev>
References: <584728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584728/commits/0cf8bbaeaba24518cb5979700f8c83413dc4953f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 69e1d1171354..24f2346447a7 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
 
   alsa-lib,
+  aws-lc,
   dbus,
   fontconfig,
   libGL,
@@ -16,9 +17,11 @@
   libxcb,
   libxkbcommon,
   openssl,
+  sqlite,
   udev,
   vulkan-loader,
   wayland,
+  zstd,
 
   copyDesktopItems,
   makeDesktopItem,
@@ -59,8 +62,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     fontconfig
     openssl
+    sqlite
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
