From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] medfile: move variable out of toplevel
Date: Wed, 03 Jun 2026 23:43:59 +0000
Message-ID: <527785.patch.79fb907ccc4d@nixpkgs.nixlore.dev>
In-Reply-To: <527785@nixpkgs.nixlore.dev>
References: <527785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527785/commits/79fb907ccc4df76698fa5c1ddc3d879283f9c53a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/medfile/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/medfile/default.nix b/pkgs/development/libraries/medfile/default.nix
index b3624f93dd3c..a817b94053e8 100644
--- a/pkgs/development/libraries/medfile/default.nix
+++ b/pkgs/development/libraries/medfile/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ hdf5 ];
+  buildInputs = [ (hdf5.override { apiVersion = "v110"; }) ];
 
   checkPhase = "make test";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae72b6e1fa76..7e3b67d5c661 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2571,9 +2571,7 @@ with pkgs;
     inherit (python3Packages) ansi2html;
   };
 
-  medfile = callPackage ../development/libraries/medfile {
-    hdf5 = hdf5.override { apiVersion = "v110"; };
-  };
+  medfile = callPackage ../development/libraries/medfile { };
 
   mhonarc = perlPackages.MHonArc;
 
