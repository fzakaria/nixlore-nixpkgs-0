From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-frdp: reduce platform support to linux
Date: Fri, 28 Aug 2026 17:27:16 +0000
Message-ID: <557453.patch.7461a4a29a6e@nixpkgs.nixlore.dev>
In-Reply-To: <557453@nixpkgs.nixlore.dev>
References: <557453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557453/commits/7461a4a29a6e674b5dce64fb2a318365a4bb5fe1
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome.generate_gir` requires loading `libfuse3.4.dylib` at build time,
but nixpkgs only provides stubs for macFUSE (macfuse-stubs) due to
license restrictions.

To reproduce the failing library load, add

```
env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
```

and then try to build the package on darwin.

This package has been broken on darwin for a long time (last succeeding
build on Hydra was in 2023). It also has only one reverse dependency
(gnome-connections), which has `meta.platforms = lib.platforms.linux`.

Hydra: https://hydra.nixos.org/build/343492759
---
 pkgs/by-name/gt/gtk-frdp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtk-frdp/package.nix b/pkgs/by-name/gt/gtk-frdp/package.nix
index 27a79d56f61b..d9e2cd2c4e81 100644
--- a/pkgs/by-name/gt/gtk-frdp/package.nix
+++ b/pkgs/by-name/gt/gtk-frdp/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation {
     description = "RDP viewer widget for GTK";
     teams = [ lib.teams.gnome ];
     license = lib.licenses.lgpl3Plus;
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
   };
 }
