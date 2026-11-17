From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.emsutil: 0.8.3-unstable-2026-08-03 -> 1.1.6
Date: Tue, 17 Nov 2026 11:13:47 +0000
Message-ID: <589464.patch.f32b7d8d99b1@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464/commits/f32b7d8d99b1dfd0a9ec492b113b65764568f6e8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/emsutil/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/emsutil/default.nix b/pkgs/development/python-modules/emsutil/default.nix
index 3b57d73c8b4e..01cbd5962fe7 100644
--- a/pkgs/development/python-modules/emsutil/default.nix
+++ b/pkgs/development/python-modules/emsutil/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  nix-update-script,
 
   # build-system
   hatchling,
@@ -19,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "emsutil";
-  version = "0.8.3-unstable-2026-08-03";
+  version = "1.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FennisRobert";
     repo = "emsutil";
-    rev = "18449659ca374ba84f02709a0d245b6bebb8ddb6";
-    hash = "sha256-9kyEBNKKP9Dz6s1svzq6C3ow27jV+zwz2M82gJndZsg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kj2GtnHYItM0HQnWOaxtReo49a/fQs00J9u145+BsZY=";
   };
 
   build-system = [
@@ -51,11 +50,6 @@ buildPythonPackage (finalAttrs: {
     "emsutil"
   ];
 
-  # TODO: remove after new release (>0.8.3)
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
-
   meta = {
     description = "Utilities for the EMerge software suite";
     homepage = "https://github.com/FennisRobert/emsutil";
