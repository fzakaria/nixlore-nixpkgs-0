From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rWrapper,radianWrapper,rstudioWrapper,rstudioServerWrapper: use makeBinaryWrapper
Date: Mon, 16 Mar 2026 23:09:17 +0000
Message-ID: <500546.patch.0998cf85d072@nixpkgs.nixlore.dev>
In-Reply-To: <500546@nixpkgs.nixlore.dev>
References: <500546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500546/commits/0998cf85d07207fecf8896b93996ae912e279252
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/wrapper-radian.nix  | 4 ++--
 pkgs/development/r-modules/wrapper-rstudio.nix | 4 ++--
 pkgs/development/r-modules/wrapper.nix         | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
index 3b9938b78db6..1c340b18fcfd 100644
--- a/pkgs/development/r-modules/wrapper-radian.nix
+++ b/pkgs/development/r-modules/wrapper-radian.nix
@@ -3,7 +3,7 @@
   runCommand,
   R,
   radian,
-  makeWrapper,
+  makeBinaryWrapper,
   recommendedPackages,
   packages,
   wrapR ? false,
@@ -21,7 +21,7 @@ runCommand (radian.name + "-wrapper")
     ++ recommendedPackages
     ++ packages;
 
-    nativeBuildInputs = [ makeWrapper ];
+    nativeBuildInputs = [ makeBinaryWrapper ];
 
     passthru = { inherit recommendedPackages; };
 
diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index c306e83edcac..2c920ad425b6 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -4,7 +4,7 @@
   runCommand,
   R,
   rstudio,
-  makeWrapper,
+  makeBinaryWrapper,
   recommendedPackages,
   packages,
   fontconfig,
@@ -15,7 +15,7 @@ runCommand (rstudio.name + "-wrapper")
     preferLocalBuild = true;
     allowSubstitutes = false;
 
-    nativeBuildInputs = [ makeWrapper ];
+    nativeBuildInputs = [ makeBinaryWrapper ];
     dontWrapQtApps = true;
 
     buildInputs = [
diff --git a/pkgs/development/r-modules/wrapper.nix b/pkgs/development/r-modules/wrapper.nix
index e1b96aecfe28..05545f71f678 100644
--- a/pkgs/development/r-modules/wrapper.nix
+++ b/pkgs/development/r-modules/wrapper.nix
@@ -2,7 +2,7 @@
   lib,
   symlinkJoin,
   R,
-  makeWrapper,
+  makeBinaryWrapper,
   recommendedPackages,
   packages,
 }:
@@ -19,7 +19,7 @@ symlinkJoin {
   buildInputs = [ R ] ++ recommendedPackages ++ packages;
   paths = [ R ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   postBuild = ''
     cd ${R}/bin
