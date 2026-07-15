From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fsnav: add darwin to supported platforms
Date: Wed, 15 Jul 2026 22:35:45 +0000
Message-ID: <542392.patch.226af3aca750@nixpkgs.nixlore.dev>
In-Reply-To: <542392@nixpkgs.nixlore.dev>
References: <542392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542392/commits/226af3aca7508c59e65aca5ba54894356f41f2ea
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsnav/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
index feef5f9b4a6e..19c45e285aea 100644
--- a/pkgs/by-name/fs/fsnav/package.nix
+++ b/pkgs/by-name/fs/fsnav/package.nix
@@ -30,10 +30,12 @@ stdenv.mkDerivation rec {
     freetype
     libpng
     libjpeg
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isLinux [
     libGL
     libGLU
     freeglut
-  ];
+  ]);
 
   preBuild = ''
     makeFlagsArray+=(
@@ -54,7 +56,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ aaravrav ];
     mainProgram = "fsnav";
-    platforms = with lib.platforms; linux;
+    platforms = with lib.platforms; linux ++ darwin;
     broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 
