From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fasm: move top-level args into default.nix
Date: Fri, 27 Nov 2026 14:37:51 +0000
Message-ID: <594204.patch.7f12a5b291c3@nixpkgs.nixlore.dev>
In-Reply-To: <594204@nixpkgs.nixlore.dev>
References: <594204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594204/commits/7f12a5b291c3218b919229083181fe22cc0f6a2c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fasm/default.nix | 1 +
 pkgs/top-level/all-packages.nix             | 6 +-----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/fasm/default.nix b/pkgs/development/compilers/fasm/default.nix
index 0552d9bb21f6..ee43da001cc9 100644
--- a/pkgs/development/compilers/fasm/default.nix
+++ b/pkgs/development/compilers/fasm/default.nix
@@ -3,6 +3,7 @@
   lib,
   fasm-bin,
   isx86_64,
+  # Run the updater with native tools rather than the 32-bit bootstrap tools.
   updateScript ? fasm-bin.updateScript,
 }:
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aff3bab81ca..2d01d2b9643b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2837,11 +2837,7 @@ with pkgs;
 
   elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
 
-  fasm = pkgsi686Linux.callPackage ../development/compilers/fasm {
-    inherit (stdenv.hostPlatform) isx86_64;
-    # Run the updater with native tools rather than the 32-bit bootstrap tools.
-    inherit (fasm-bin) updateScript;
-  };
+  fasm = pkgsi686Linux.callPackage ../development/compilers/fasm { };
 
   filecheck = with python3Packages; toPythonApplication filecheck;
 
