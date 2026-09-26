From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvfs: reduce platform support to linux
Date: Sat, 26 Sep 2026 18:16:19 +0000
Message-ID: <567215.patch.f6571eb5ae20@nixpkgs.nixlore.dev>
In-Reply-To: <567215@nixpkgs.nixlore.dev>
References: <567215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567215/commits/f6571eb5ae20967c026bf250c25531d5baa83652
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gvfs uses `explicit_bzero`, which is not available on darwin.

Hydra: https://hydra.nixos.org/build/345660722
---
 pkgs/by-name/gv/gvfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index 041007059cee..b681e59170e0 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     description =
       "Virtual Filesystem support library" + lib.optionalString gnomeSupport " (full GNOME support)";
     license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
     teams = [ lib.teams.gnome ];
   };
 })
