From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshcentral: unpin nodejs_22
Date: Fri, 20 Nov 2026 02:36:36 +0000
Message-ID: <590715.patch.2e64b05809c0@nixpkgs.nixlore.dev>
In-Reply-To: <590715@nixpkgs.nixlore.dev>
References: <590715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590715/commits/2e64b05809c048d87f6b3a990cd04e0c828cc19f
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshcentral/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/meshcentral/package.nix b/pkgs/by-name/me/meshcentral/package.nix
index 486572052d15..da04f17215be 100644
--- a/pkgs/by-name/me/meshcentral/package.nix
+++ b/pkgs/by-name/me/meshcentral/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_22,
+  nodejs,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -17,10 +17,9 @@ buildNpmPackage (finalAttrs: {
   };
 
   npmDepsHash = "sha256-7AajJbMRirj1diuSIHC8MgYMChsZfvq1t+IBk0y/46Y=";
-  # Using the npmDeps with a newer nodejs causes `npm ci` errors, also upstream
-  # states they stick to the LTS version of nodejs:
-  # https://meshcentral.com/docs/MeshCentral2InstallGuide.pdf
-  nodejs = nodejs_22;
+
+  # node-gyp needs distutils
+  nativeBuildInputs = [ (nodejs.python.withPackages (ps: [ ps.setuptools ])) ];
 
   patches = [
     ./fix-js-include-paths.patch
