From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngoptimizer: Fix build, ignore warning
Date: Sun, 22 Nov 2026 09:24:45 +0000
Message-ID: <591660.patch.4b4987ba5c17@nixpkgs.nixlore.dev>
In-Reply-To: <591660@nixpkgs.nixlore.dev>
References: <591660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591660/commits/4b4987ba5c17016d4df3c3e832a44c2c17d86f74
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngoptimizer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pn/pngoptimizer/package.nix b/pkgs/by-name/pn/pngoptimizer/package.nix
index c1c4b6c70473..a154e1f34bbf 100644
--- a/pkgs/by-name/pn/pngoptimizer/package.nix
+++ b/pkgs/by-name/pn/pngoptimizer/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Fix build with GCC 15
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=old-style-definition";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=old-style-definition -Wno-error=unused-but-set-variable";
 
   postInstall = ''
     mv $out/usr/bin $out/bin
