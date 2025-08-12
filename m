From: "Daniel Beecham" <daniel@beecham.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyscreeze: Run the checkPhase only for Linux
Date: Tue, 12 Aug 2025 12:46:07 +0000
Message-ID: <433085.patch.4413283a4cfd@nixpkgs.nixlore.dev>
In-Reply-To: <433085@nixpkgs.nixlore.dev>
References: <433085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433085/commits/4413283a4cfda7132d15fb07bfbfa5f308ffa102
X-GitHub-Login: dbeecham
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
