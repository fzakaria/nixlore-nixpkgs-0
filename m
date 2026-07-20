From: "Vasileios Papadimas" <papadimas@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ld64: enable libcxxhardeningfast
Date: Mon, 20 Jul 2026 09:58:04 +0000
Message-ID: <543790.patch.19385f1f4b44@nixpkgs.nixlore.dev>
In-Reply-To: <543790@nixpkgs.nixlore.dev>
References: <543790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543790/commits/19385f1f4b4410c609b5927c9266527d6ba54e40
X-GitHub-Login: ppdms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ld64/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
index 3fe99a8d8e3f..5fccdee6296c 100644
--- a/pkgs/by-name/ld/ld64/package.nix
+++ b/pkgs/by-name/ld/ld64/package.nix
@@ -139,9 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
     xar
   ];
 
-  # ld built with this fails to link glib's gio
-  hardeningDisable = [ "libcxxhardeningfast" ];
-
   dontUseCmakeConfigure = true; # CMake is only needed because it’s used by Meson to find LLVM.
 
   mesonBuildType = "release";
