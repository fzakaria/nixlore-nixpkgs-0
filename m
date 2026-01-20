From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wrapPython: use pkgsBuildTarget.makeWrapper by default
Date: Tue, 20 Jan 2026 10:13:36 +0000
Message-ID: <481907.patch.05f2df97d500@nixpkgs.nixlore.dev>
In-Reply-To: <481907@nixpkgs.nixlore.dev>
References: <481907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481907/commits/05f2df97d50035b731eb7786e10e37b78b5181a0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-merge/package.nix                 | 5 +----
 pkgs/development/interpreters/python/hooks/default.nix | 4 +---
 pkgs/development/interpreters/python/wrap-python.nix   | 4 ++--
 3 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ya/yaml-merge/package.nix b/pkgs/by-name/ya/yaml-merge/package.nix
index 2023c3d16d65..ea5431962c8b 100644
--- a/pkgs/by-name/ya/yaml-merge/package.nix
+++ b/pkgs/by-name/ya/yaml-merge/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   python3Packages,
-  pkgsHostTarget,
 }:
 
 stdenv.mkDerivation {
@@ -19,9 +18,7 @@ stdenv.mkDerivation {
 
   pythonPath = with python3Packages; [ pyyaml ];
   nativeBuildInputs = [
-    # Not `python3Packages.wrapPython` to workaround `python3Packages.wrapPython.__spliced.buildHost` having the wrong `pythonHost`
-    # See https://github.com/NixOS/nixpkgs/issues/434307
-    pkgsHostTarget.python3Packages.wrapPython
+    python3Packages.wrapPython
   ];
 
   installPhase = ''
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 0bba05d7330e..88e3f052fb37 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -473,9 +473,7 @@ in
     } ./wheel-unpack-hook.sh
   ) { };
 
-  wrapPython = callPackage ../wrap-python.nix {
-    inherit (pkgs.buildPackages) makeWrapper;
-  };
+  wrapPython = callPackage ../wrap-python.nix { };
 
   sphinxHook = callPackage (
     { makePythonHook, installShellFiles }:
diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index 0bc93d600ea7..564a7017b845 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -2,12 +2,12 @@
   lib,
   python,
   makePythonHook,
-  makeWrapper,
+  pkgsBuildTarget,
 }:
 
 makePythonHook {
   name = "wrap-python-hook";
-  propagatedBuildInputs = [ makeWrapper ];
+  propagatedBuildInputs = [ pkgsBuildTarget.makeWrapper ];
   substitutions.sitePackages = python.sitePackages;
   substitutions.executable = python.interpreter;
   substitutions.python = python.pythonOnBuildForHost;
