From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: 3.7.9 -> 3.8.0
Date: Sat, 03 Jan 2026 03:38:22 +0000
Message-ID: <476491.patch.8b9d515f6120@nixpkgs.nixlore.dev>
In-Reply-To: <476491@nixpkgs.nixlore.dev>
References: <476491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476491/commits/8b9d515f612019bc1e3f227a90d6f50233886822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed unneeded patches
Changelog: https://invent.kde.org/education/kstars/-/blob/master/ChangeLog

(cherry picked from commit f64f6317ec471a7718e838146861c6400d6866c4)
---
 pkgs/by-name/ks/kstars/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index 0139cf5227b6..0d499b450ff0 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -23,22 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kstars";
-  version = "3.7.9";
+  version = "3.8.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
-    hash = "sha256-aE2gtAGzLBcUk+Heg+ZOMLd1wX6VEbrSpxkWETmlEZc=";
+    hash = "sha256-npB0maYIdAZgHBVZqQ9lUe9VfvRkI3E1WSnG7RIYje4=";
   };
 
-  # Qt 6.10 build patch from master
-  # can be removed with next release
-  patches = [
-    (fetchpatch2 {
-      url = "https://invent.kde.org/education/kstars/-/commit/ce53888e6dbaeb1b9239fca55288b5ead969b5a7.diff";
-      hash = "sha256-awZeOLlG1vlCWC+QfypqHIIYexpywRmNT1ACdkqqLt4=";
-    })
-  ];
-
   nativeBuildInputs = with kdePackages; [
     extra-cmake-modules
     kdoctools
