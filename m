From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] legendary-gl: 0.20.34 -> 0.21.0; modernize
Date: Sun, 09 Aug 2026 15:19:19 +0000
Message-ID: <550824.patch.0ef4cd19ecb4@nixpkgs.nixlore.dev>
In-Reply-To: <550824@nixpkgs.nixlore.dev>
References: <550824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550824/commits/0ef4cd19ecb4d9789a6e1d22d3795f7ca11f051f
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/legendary-gl/legendary/releases/tag/0.21.0
Diff: https://github.com/legendary-gl/legendary/compare/0.20.34...0.21.0

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 pkgs/by-name/le/legendary-gl/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/le/legendary-gl/package.nix b/pkgs/by-name/le/legendary-gl/package.nix
index a002532fa7bd..7a95a86a08b4 100644
--- a/pkgs/by-name/le/legendary-gl/package.nix
+++ b/pkgs/by-name/le/legendary-gl/package.nix
@@ -1,27 +1,28 @@
 {
   lib,
-  gitUpdater,
+  nix-update-script,
   fetchFromGitHub,
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "legendary-gl"; # Name in pypi
-  version = "0.20.34";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "legendary-gl";
     repo = "legendary";
-    rev = "56d439ed2d3d9f34e2b08fa23e627c23a487b8d6";
-    hash = "sha256-yCHeeEGw+9gtRMGyIhbStxJhmSM/1Fqly7HSRDkZILQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-k5zVjXibYWS0F1by1uNOynuun9WfU0WuK3ResqsG7I0=";
   };
 
   build-system = with python3Packages; [
-    setuptools
+    uv-build
   ];
 
   dependencies = with python3Packages; [
+    pycryptodomex
     requests
     filelock
   ];
@@ -31,7 +32,7 @@ python3Packages.buildPythonApplication {
 
   pythonImportsCheck = [ "legendary" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Free and open-source Epic Games Launcher alternative";
@@ -40,4 +41,4 @@ python3Packages.buildPythonApplication {
     maintainers = with lib.maintainers; [ equirosa ];
     mainProgram = "legendary";
   };
-}
+})
