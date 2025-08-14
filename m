From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isabelle: add option to build with emacs integration
Date: Thu, 14 Aug 2025 17:56:57 +0000
Message-ID: <433747.patch.22e2d0f27357@nixpkgs.nixlore.dev>
In-Reply-To: <433747@nixpkgs.nixlore.dev>
References: <433747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433747/commits/22e2d0f27357f6fc19c06ce0c4643aa14ee1999c
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 17 insertions(+)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index e9d3ec865eca..571d4e1d6a74 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -18,6 +18,7 @@
   isabelle-components,
   symlinkJoin,
   fetchhg,
+  withEmacsIntegration ? false,
 }:
 
 let
@@ -53,6 +54,13 @@ let
     '';
   };
 
+  isabelle-emacs-src = fetchFromGitHub {
+    owner = "m-fleury";
+    repo = "isabelle-emacs";
+    rev = "Isabelle2025-vsce";
+    hash = "sha256-L9yKm0qrK/BJzoTTwlaX30actZTg6P4+gt2j+JKQ+oo=";
+  };
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "isabelle";
@@ -99,6 +107,13 @@ stdenv.mkDerivation (finalAttrs: {
     sourceRoot=${finalAttrs.dirname}
   '';
 
+  prePatch = lib.optionalString withEmacsIntegration ''
+    rm -rf src/
+    cp -r ${isabelle-emacs-src}/src ./
+    cp ${isabelle-emacs-src}/etc/build.props etc/
+    chmod -R +w ./src
+  '';
+
   postPatch = ''
     patchShebangs lib/Tools/ bin/
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a7a5c9e0ecf..6117abfa0965 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15242,6 +15242,8 @@ with pkgs;
   };
   isabelle-components = recurseIntoAttrs (callPackage ../by-name/is/isabelle/components { });
 
+  isabelle-emacs = isabelle.override { withEmacsIntegration = true; };
+
   lean3 = lean;
 
   leo2 = callPackage ../applications/science/logic/leo2 {
