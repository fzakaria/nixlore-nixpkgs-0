From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: replace nix_2_24 with nix_2_28
Date: Fri, 29 Aug 2025 13:55:10 +0000
Message-ID: <438271.patch.0beac304d757@nixpkgs.nixlore.dev>
In-Reply-To: <438271@nixpkgs.nixlore.dev>
References: <438271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438271/commits/0beac304d7570c843ae914aea5af15c0f7f22297
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a partial backport of the nix_2_24 removal PR, containing
only the CI testing changes that update the tested nix versions.

(cherry picked from commit 1b7637ff0806095b09bfd4380d435050acffd006)
---
 ci/default.nix        | 2 +-
 lib/tests/release.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index da6e3f877e3b..19229e85414e 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -147,7 +147,7 @@ rec {
   parse = pkgs.lib.recurseIntoAttrs {
     latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
     lix = pkgs.callPackage ./parse.nix { nix = pkgs.lix; };
-    nix_2_24 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_24; };
+    nix_2_28 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_28; };
   };
   shell = import ../shell.nix { inherit nixpkgs system; };
   tarball = import ../pkgs/top-level/make-tarball.nix {
diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 1f8c666eab01..91d0d69d1e14 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -16,7 +16,7 @@
   pkgsBB ? pkgs.pkgsBuildBuild,
   nix ? pkgs-nixVersions.stable,
   nixVersions ? [
-    pkgs-nixVersions.nix_2_24
+    pkgs-nixVersions.nix_2_28
     nix
     pkgs-nixVersions.latest
   ],
