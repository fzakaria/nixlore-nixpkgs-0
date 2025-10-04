From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gamescope-wsi: depend on libxcb independently of libx11 propagating it
Date: Sat, 04 Oct 2025 22:12:29 +0000
Message-ID: <448655.patch.26b10326bf7c@nixpkgs.nixlore.dev>
In-Reply-To: <448655@nixpkgs.nixlore.dev>
References: <448655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448655/commits/26b10326bf7c4a5e67a7bc762783c576c6832f30
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe libxcb should be `optionals enableWsi` since the change didn't
break the gamescope package without Wsi, but i found out it also builds
fine if i move libx11 to `optionals enableWsi` so this is something
the gamescope maintainers have to figure out.

(cherry picked from commit 7f40bf78b5c30b674dde260d0b912760e3dcf2f6)
---
 pkgs/by-name/ga/gamescope/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 522103f30c24..a05bd0bd278a 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -129,6 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     hwdata
     xorg.libX11
+    xorg.libxcb
     wayland
     wayland-protocols
     vulkan-loader
