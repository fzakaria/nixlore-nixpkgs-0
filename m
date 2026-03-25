From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlog: fix build
Date: Wed, 25 Mar 2026 08:54:30 +0000
Message-ID: <503293.patch.39b3f1f433ea@nixpkgs.nixlore.dev>
In-Reply-To: <503293@nixpkgs.nixlore.dev>
References: <503293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503293/commits/39b3f1f433ea697ffed1480f8e2f1b50c84f2dd1
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set -Wno-old-style-definition.
---
 pkgs/by-name/xl/xlog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xl/xlog/package.nix b/pkgs/by-name/xl/xlog/package.nix
index 68c2d5d4ba3c..7b1b441fa01c 100644
--- a/pkgs/by-name/xl/xlog/package.nix
+++ b/pkgs/by-name/xl/xlog/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # glib-2.62 deprecations
-  env.NIX_CFLAGS_COMPILE = "-DGLIB_DISABLE_DEPRECATION_WARNINGS";
+  env.NIX_CFLAGS_COMPILE = "-DGLIB_DISABLE_DEPRECATION_WARNINGS -Wno-old-style-definition";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
