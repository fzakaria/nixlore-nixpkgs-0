From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] xorg-server: fix runtime errors
Date: Wed, 17 Dec 2025 08:34:56 +0000
Message-ID: <471587.patch.6db84085ed3d@nixpkgs.nixlore.dev>
In-Reply-To: <471587@nixpkgs.nixlore.dev>
References: <471587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471587/commits/6db84085ed3d8eb7c8136011377b7dc93efd8450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add "bindnow" to `hardeningDisable`

Previously was there for 10 years:
https://github.com/NixOS/nixpkgs/commit/f519a255a56e7c42d04d1beb666d685078cc7e18

Removed during refactor:
https://github.com/NixOS/nixpkgs/commit/f7764be128f09512e80b7a911728ae52089cb959

Fixes runtime errors in nixos tests using `xorg-server`:
```
xserver-wrapper[823]: (II) LoadModule: "modesetting"
xserver-wrapper[823]: (II) Loading
/nix/store/lrbawv4ccl0x12nwrmbbzpxmzjj1z5r6-xorg-server-21.1.20/lib/xorg/modules/drivers/modesetting_drv.so
xserver-wrapper[823]: (EE) Failed to load
/nix/store/lrbawv4ccl0x12nwrmbbzpxmzjj1z5r6-xorg-server-21.1.20/lib/xorg/modules/drivers/modesetting_drv.so:
/nix/store/lrbawv4ccl0x12nwrmbbzpxmzjj1z5r6-xorg-server-21.1.20/lib/xorg/modules/drivers/modesetting_drv.so:
undefined symbol: gbm_bo_get_plane_count
xserver-wrapper[823]: (EE) Failed to load module "modesetting" (loader failed, 0)
xserver-wrapper[823]: (EE) No drivers available.
```
---
 pkgs/by-name/xo/xorg-server/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 271d279dd4a4..58d2178993c6 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -151,6 +151,14 @@ stdenv.mkDerivation (finalAttrs: {
     mesa
   ];
 
+  hardeningDisable = [
+    # Removing this breaks GLAMOR due to failing to find libgbm symbols at runtime:
+    # Failed to load /...modesetting_drv.so: /...modesetting_drv.so: undefined symbol: gbm_bo_get_plane_count
+    # This is likely some load order weirdness, but we don't have a better solution for now.
+    # FIXME: fix this properly.
+    "bindnow"
+  ];
+
   propagatedBuildInputs = [
     dbus
     libepoxy
