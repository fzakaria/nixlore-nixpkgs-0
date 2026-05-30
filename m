From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: splice properly wrapPython along with all other python-package.nix
Date: Sat, 30 May 2026 18:20:39 +0000
Message-ID: <526062.patch.47996d97c233@nixpkgs.nixlore.dev>
In-Reply-To: <526062@nixpkgs.nixlore.dev>
References: <526062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526062/commits/47996d97c2332cdfb84ecf08bc190db925f2978d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves #434307.
---
 pkgs/by-name/ya/yaml-merge/package.nix                 | 5 +----
 pkgs/development/interpreters/python/hooks/default.nix | 4 ----
 pkgs/development/interpreters/python/wrap-python.nix   | 5 ++++-
 pkgs/servers/samba/4.x.nix                             | 6 +-----
 pkgs/top-level/python-packages.nix                     | 2 ++
 5 files changed, 8 insertions(+), 14 deletions(-)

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
index 1006172c9945..36185fa8a79e 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -481,10 +481,6 @@ in
     } ./wheel-unpack-hook.sh
   ) { };
 
-  wrapPython = callPackage ../wrap-python.nix {
-    inherit (pkgs.buildPackages) makeWrapper;
-  };
-
   sphinxHook = callPackage (
     { makePythonHook, installShellFiles }:
     makePythonHook {
diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index 0bc93d600ea7..5ef74e9d2b55 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -11,7 +11,10 @@ makePythonHook {
   substitutions.sitePackages = python.sitePackages;
   substitutions.executable = python.interpreter;
   substitutions.python = python.pythonOnBuildForHost;
-  substitutions.pythonHost = python;
+  # TODO(@doronbehar) This should have been python.pythonOnHostForHost - the
+  # same way it works in ../lua-5/wrap-lua.nix, but from some reason it
+  # doesn't work.
+  substitutions.pythonHost = python.pythonOnTargetForTarget;
   substitutions.magicalSedExpression =
     let
       # Looks weird? Of course, it's between single quoted shell strings.
diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 22f9cbf3aba3..fc2c50289abc 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -35,7 +35,6 @@
   rpcsvc-proto,
   bash,
   python3Packages,
-  pkgsHostTarget,
   nixosTests,
   libiconv,
   testers,
@@ -119,10 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     python3Packages.python
-    # Not `python3Packages.wrapPython` to workaround
-    # `python3Packages.wrapPython.__spliced.buildHost` having the wrong
-    # `pythonHost`. See https://github.com/NixOS/nixpkgs/issues/434307
-    pkgsHostTarget.python3Packages.wrapPython
+    python3Packages.wrapPython
     wafHook
     pkg-config
     bison
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdd6de621e08..05ed6fbf995b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25,6 +25,8 @@ self: super: with self; {
     );
   };
 
+  wrapPython = callPackage ../development/interpreters/python/wrap-python.nix { };
+
   setuptools = callPackage ../development/python-modules/setuptools { };
 
   # by_regex ensures inherit statements are sorted after the (first) attribute name that is inherited.
