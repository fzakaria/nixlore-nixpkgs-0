From: "zinzilulo" <214774502+zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] gprbuild: remove relocatable build patch
Date: Thu, 09 Jul 2026 10:25:17 +0000
Message-ID: <539937.patch.90572a738389@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937/commits/90572a738389d2c3321e1f2fff83a4587c3e609d
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch causes gprbuild to look for libgnarl in its own lib directory,
where it is not available.
---
 pkgs/development/ada-modules/gprbuild/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/ada-modules/gprbuild/default.nix b/pkgs/development/ada-modules/gprbuild/default.nix
index b722f012d431..cf9df1247d6a 100644
--- a/pkgs/development/ada-modules/gprbuild/default.nix
+++ b/pkgs/development/ada-modules/gprbuild/default.nix
@@ -47,13 +47,7 @@ stdenv.mkDerivation {
     NIX_LDFLAGS = "-headerpad_max_install_names";
   };
 
-  patches =
-    gprbuild-boot.patches
-    # Fixes gprbuild being linked statically always. Based on the AUR's patch:
-    # https://aur.archlinux.org/cgit/aur.git/plain/0001-Makefile-build-relocatable-instead-of-static-binary.patch?h=gprbuild&id=bac524c76cd59c68fb91ef4dfcbe427357b9f850
-    ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
-      ./gprbuild-relocatable-build.patch
-    ];
+  patches = gprbuild-boot.patches;
 
   buildFlags = [
     "all"
