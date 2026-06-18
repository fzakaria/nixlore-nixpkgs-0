From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qt6Packages: simplify qt6 dependency injection
Date: Thu, 18 Jun 2026 18:54:33 +0000
Message-ID: <533069.patch.65954810f991@nixpkgs.nixlore.dev>
In-Reply-To: <533069@nixpkgs.nixlore.dev>
References: <533069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533069/commits/65954810f99130f6f5f0dc5a3a629fd5c91f8b18
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not appear to be necessary anymore; the output does not have the `__spliced`
---
 pkgs/top-level/qt6-packages.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 7dc5320476b1..55a98c7b5211 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -8,17 +8,13 @@
   lib,
   config,
   __splicedPackages,
-  pkgsHostTarget,
   kdePackages, # TODO why tf. are we using its callPackage here??
   ... # FIXME
 }:
 
 let
-  pkgs = __splicedPackages;
-  # qt6 set should not be pre-spliced to prevent spliced packages being a part of an unspliced set
-  # 'pkgsCross.aarch64-multiplatform.pkgsBuildTarget.targetPackages.qt6Packages.qtbase' should not have a `__spliced` but if qt6 is pre-spliced then it will have one.
-  # pkgsHostTarget == pkgs
-  qt6 = pkgsHostTarget.qt6;
+  pkgs = __splicedPackages; # TODO still necessary?
+  inherit (pkgs) qt6;
 in
 
 qt6.overrideScope (
