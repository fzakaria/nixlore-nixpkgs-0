From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] meshlabl{,-unstable}: move darwin conditionals to package.nix
Date: Mon, 20 Oct 2025 18:40:15 +0000
Message-ID: <453948.patch.a22b922b6db4@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948/commits/a22b922b6db43342f774c7f1fd1454fda7a77711
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshlab-unstable/package.nix | 4 +++-
 pkgs/by-name/me/meshlab/package.nix          | 4 +++-
 pkgs/top-level/all-packages.nix              | 8 --------
 3 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/me/meshlab-unstable/package.nix b/pkgs/by-name/me/meshlab-unstable/package.nix
index 6b6ab1135398..c68a4958702a 100644
--- a/pkgs/by-name/me/meshlab-unstable/package.nix
+++ b/pkgs/by-name/me/meshlab-unstable/package.nix
@@ -24,9 +24,11 @@
   corto,
   openctm,
   structuresynth,
-}:
+}@args:
 
 let
+  stdenv = if args.stdenv.hostPlatform.isDarwin then llvmPackages_18.stdenv else args.stdenv;
+
   tinygltf-src = fetchFromGitHub {
     owner = "syoyo";
     repo = "tinygltf";
diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
index aab146593ecd..b7b45ed09b41 100644
--- a/pkgs/by-name/me/meshlab/package.nix
+++ b/pkgs/by-name/me/meshlab/package.nix
@@ -25,9 +25,11 @@
   corto,
   openctm,
   structuresynth,
-}:
+}@args:
 
 let
+  stdenv = if args.stdenv.hostPlatform.isDarwin then llvmPackages_18.stdenv else args.stdenv;
+
   tinygltf-src = fetchFromGitHub {
     owner = "syoyo";
     repo = "tinygltf";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e91371bccf9d..9a39ec351cbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11459,14 +11459,6 @@ with pkgs;
 
   mercurialFull = mercurial.override { fullBuild = true; };
 
-  meshlab = callPackage ../by-name/me/meshlab/package.nix {
-    stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_18.stdenv else stdenv;
-  };
-
-  meshlab-unstable = callPackage ../by-name/me/meshlab-unstable/package.nix {
-    stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_18.stdenv else stdenv;
-  };
-
   meshcentral = callPackage ../tools/admin/meshcentral { };
 
   michabo = libsForQt5.callPackage ../applications/misc/michabo { };
