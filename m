From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/44] darwin.dyld: remove source release bootstrap workaround
Date: Sat, 18 Apr 2026 19:01:47 +0000
Message-ID: <511211.patch.8e87b5c47fc9@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/8e87b5c47fc995a81b1f4d7f27c07742899fe409
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/dy/dyld/package.nix        | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
index eda8c5d8df5a..5e6217ddef7d 100644
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
@@ -8,7 +8,7 @@
   openssl,
   pkg-config,
   pkgsBuildHost,
-  pkgs,
+  sourceRelease,
   stdenvNoCC,
 }:
 
@@ -20,23 +20,11 @@ let
     hash = "sha256-0ybVcwHuGEdThv0PPjYQc3SW0YVOyrM3/L9zG/l1Vtk=";
   };
 
-  f =
-    pkgs: prev:
-    if
-      !pkgs.stdenv.hostPlatform.isDarwin
-      || pkgs.stdenv.name == "bootstrap-stage0-stdenv-darwin"
-      || !(pkgs.stdenv ? __bootPackages)
-    then
-      prev.darwin.sourceRelease
-    else
-      f pkgs.stdenv.__bootPackages pkgs;
-  bootstrapSourceRelease = f pkgs pkgs;
-  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
-  launchd = bootstrapSourceRelease "launchd";
-  Libc = bootstrapSourceRelease "Libc";
-  libplatform = bootstrapSourceRelease "libplatform";
-  libpthread = bootstrapSourceRelease "libpthread";
-  xnu = bootstrapSourceRelease "xnu";
+  launchd = sourceRelease "launchd";
+  Libc = sourceRelease "Libc";
+  libplatform = sourceRelease "libplatform";
+  libpthread = sourceRelease "libpthread";
+  xnu = sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "dyld-deps-private-headers";
