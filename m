From: "Chris Hodapp" <chris@hodapp.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Don't add archives concept
Date: Tue, 02 Dec 2025 06:57:19 +0000
Message-ID: <467044.patch.6e8790122fd7@nixpkgs.nixlore.dev>
In-Reply-To: <467044@nixpkgs.nixlore.dev>
References: <467044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467044/commits/6e8790122fd78bb588e5ca7331c3219f2b54657f
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 4a8eb20ab3a5..8343cecba5fb 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -28,8 +28,6 @@ let
         pname = "coreboot-toolchain-${arch}";
         version = "25.09";
 
-        archives = ./stable.nix;
-
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = finalAttrs.version;
@@ -65,7 +63,7 @@ let
           mkdir -p util/crossgcc/tarballs
 
           ${lib.concatMapStringsSep "\n" (file: "ln -s ${file.archive} util/crossgcc/tarballs/${file.name}") (
-            callPackage finalAttrs.archives { }
+            callPackage ./stable.nix { }
           )}
 
           patchShebangs util/genbuild_h/genbuild_h.sh
