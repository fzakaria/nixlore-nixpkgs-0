From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "python3Packages.pillow: apply patch for CVE-2026-40192"
Date: Sun, 10 May 2026 17:04:10 +0000
Message-ID: <518771.patch.ad3214aeac54@nixpkgs.nixlore.dev>
In-Reply-To: <518771@nixpkgs.nixlore.dev>
References: <518771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518771/commits/ad3214aeac5455e718dc33843b93086393554910
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 267afd619efc138ac230b285ae924faec4b9bb43.

Obsoleted by bumping to 12.2.0.
---
 pkgs/development/python-modules/pillow/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 057391033b0f..a359041b44e2 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   setuptools,
@@ -55,15 +54,6 @@ buildPythonPackage rec {
     hash = "sha256-7w6FbZLTAoUMvLtSPvafk3wSRv8TrkAAfgZ/dfu3HpA=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/python-pillow/Pillow/security/advisories/GHSA-whj4-6x5x-4v2j
-      name = "CVE-2026-40192.patch";
-      url = "https://github.com/python-pillow/Pillow/commit/3cb854e8b2bab43f40e342e665f9340d861aa628.patch";
-      hash = "sha256-7Hh72WoD7Iy/aB1J7w5X6ge3wx4lPWAQrOR6luO0FOg=";
-    })
-  ];
-
   build-system = [
     setuptools
     pybind11
