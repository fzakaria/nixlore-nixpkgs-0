From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework-assertion-engine: fix build backend
Date: Sat, 31 Oct 2026 15:49:27 +0000
Message-ID: <581450.patch.ae975ce2e074@nixpkgs.nixlore.dev>
In-Reply-To: <581450@nixpkgs.nixlore.dev>
References: <581450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581450/commits/ae975ce2e07462d2daf088f126c2406f29256c3a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 3.5.0 sdist no longer declares a Poetry build backend. Supply setuptools for the default setuptools.build_meta:__legacy__ backend used by the build frontend.

Assisted-by: Pi (gpt-6.1-sol)
---
 .../robotframework-assertion-engine/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-assertion-engine/default.nix b/pkgs/development/python-modules/robotframework-assertion-engine/default.nix
index 2c2da3b5594c..a84e5e7c7ccb 100644
--- a/pkgs/development/python-modules/robotframework-assertion-engine/default.nix
+++ b/pkgs/development/python-modules/robotframework-assertion-engine/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  poetry-core,
+  setuptools,
   robotframework,
   robotframework-pythonlibcore,
 }:
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    poetry-core
+    setuptools
   ];
 
   dependencies = [
