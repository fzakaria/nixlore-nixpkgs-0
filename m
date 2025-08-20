From: "Daniel Beecham" <daniel@beecham.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] pyscreeze: Run the checkPhase only for Linux
Date: Wed, 20 Aug 2025 16:40:37 +0000
Message-ID: <435318.patch.7381c69304a7@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/7381c69304a784a5f63a944b23a1f622a9dbc410
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scrot, xlib and xvfb-run only supports Linux, so current checks does not
support other platforms. Disable checks for platforms other than Linux.
---
 pkgs/development/python-modules/pyscreeze/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyscreeze/default.nix b/pkgs/development/python-modules/pyscreeze/default.nix
index d1cd454b9ccd..0471fbe99ee4 100644
--- a/pkgs/development/python-modules/pyscreeze/default.nix
+++ b/pkgs/development/python-modules/pyscreeze/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pillow,
@@ -20,12 +21,13 @@ buildPythonPackage {
   };
 
   pythonImportsCheck = [ "pyscreeze" ];
-  nativeCheckInputs = [
+  doCheck = stdenv.hostPlatform.isLinux;
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
     scrot
     xlib
     xvfb-run
   ];
-  checkPhase = ''
+  checkPhase = lib.optionalString stdenv.hostPlatform.isLinux ''
     python -m unittest tests.test_pillow_unavailable
     xvfb-run python -m unittest tests.test_pyscreeze
   '';
