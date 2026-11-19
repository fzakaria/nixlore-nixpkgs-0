From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goxel: fix build with gcc16
Date: Thu, 19 Nov 2026 22:03:33 +0000
Message-ID: <590625.patch.c7ae5983d4d9@nixpkgs.nixlore.dev>
In-Reply-To: <590625@nixpkgs.nixlore.dev>
References: <590625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590625/commits/c7ae5983d4d94892807c3a354706a313d18548ff
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/go/goxel/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goxel/package.nix b/pkgs/by-name/go/goxel/package.nix
index 7396258b1c2d..0885dfa77670 100644
--- a/pkgs/by-name/go/goxel/package.nix
+++ b/pkgs/by-name/go/goxel/package.nix
@@ -32,13 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
   ];
 
-  dontUseSconsBuild = true;
-  dontUseSconsInstall = true;
+  sconsFlags = [
+    "mode=release"
+    # Blanket -Werror breaks on new GCC warnings
+    "werror=no"
+  ];
+  enableParallelBuilding = true;
 
+  # The SConstruct has no install target; the Makefile's install target is used instead
+  dontUseSconsInstall = true;
   makeFlags = [ "PREFIX=$(out)" ];
 
-  buildFlags = [ "release" ];
-
   meta = {
     description = "Open Source 3D voxel editor";
     mainProgram = "goxel";
