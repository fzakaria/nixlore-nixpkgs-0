From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix build on Darwin
Date: Fri, 03 Jul 2026 01:13:31 +0000
Message-ID: <537996.patch.bef13e6ec68c@nixpkgs.nixlore.dev>
In-Reply-To: <537996@nixpkgs.nixlore.dev>
References: <537996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537996/commits/bef13e6ec68c8413a3f9ddb6c7561ca99bc77af1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa 26.1.4 includes commit[1] which makes installed Gallium
driver names use libname_suffix. Remove obsolete workaround.

[1]: https://gitlab.freedesktop.org/mesa/mesa/-/commit/ad9e702a79e6c4603004eb0fe378abac4274777d

(cherry picked from commit b9c2759bb5eda150eeb9a4bdff209144e41fc3a4)
---
 pkgs/development/libraries/mesa/darwin.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index d683cc3bfe89..fb64f9e70d60 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -59,13 +59,6 @@ stdenv.mkDerivation {
     ./opencl.patch
   ];
 
-  postPatch = ''
-    # Darwin only installs `swrast_dri.so`. It is symlinked to `libdril_dri.dylib`, but the script never terminates
-    # checking for `swrast_dri.dylib`, which isn’t what will be created.
-    substituteInPlace bin/install_megadrivers.py \
-      --replace-fail "            while ext != '.' + args.libname_suffix" "            while ext != '.so'"
-  '';
-
   outputs = [
     "out"
     "dev"
