From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] gamescope-wsi: depend on libxcb independently of libx11 propagating it
Date: Wed, 13 Aug 2025 15:08:08 +0000
Message-ID: <433420.patch.310092725b9d@nixpkgs.nixlore.dev>
In-Reply-To: <433420@nixpkgs.nixlore.dev>
References: <433420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433420/commits/310092725b9dae4eda1e1b78264697952080ef91
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe libxcb should be `optionals enableWsi` since the change didn't
break the gamescope package without Wsi, but i found out it also builds
fine if i move libx11 to `optionals enableWsi` so this is something
the gamescope maintainers have to figure out.
---
 pkgs/by-name/ga/gamescope/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 5432341d60e7..d2f824153884 100644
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
