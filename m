From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monai: 1.5.2 -> 1.6.1
Date: Fri, 16 Oct 2026 23:57:09 +0000
Message-ID: <575044.patch.7167b636fd27@nixpkgs.nixlore.dev>
In-Reply-To: <575044@nixpkgs.nixlore.dev>
References: <575044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575044/commits/7167b636fd2777405c8d2caf25843f47a08a1261
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Project-MONAI/MONAI/releases/tag/1.6.1
(cherry picked from commit 1b1c9bb121c4d4c7094419863e433762dcd93367)
---
 pkgs/development/python-modules/monai/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
index e13ec4ca0b37..11fb836a1a79 100644
--- a/pkgs/development/python-modules/monai/default.nix
+++ b/pkgs/development/python-modules/monai/default.nix
@@ -1,25 +1,28 @@
 {
   lib,
+  backports-tarfile,
   buildPythonPackage,
   fetchFromGitHub,
+  more-itertools,
   ninja,
   numpy,
   packaging,
   pybind11,
   torch,
+  versioneer,
   which,
 }:
 
 buildPythonPackage rec {
   pname = "monai";
-  version = "1.5.2";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Project-MONAI";
     repo = "MONAI";
     tag = version;
-    hash = "sha256-tRHHldNQc8Rx/oXyAEMQwIYOVtzzNpwQo8V9TdWLtO8=";
+    hash = "sha256-htzrk6ernF5LI9c1qKb1qrsHyzOTVz6nZ+msfDCmqN4=";
     # fix source non-reproducibility due to versioneer + git-archive, as with Numba, Pytensor etc. derivations:
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${src.tag})"/' $out/monai/_version.py
@@ -31,7 +34,10 @@ buildPythonPackage rec {
   '';
 
   build-system = [
+    backports-tarfile
+    more-itertools
     ninja
+    versioneer
     which
   ];
 
