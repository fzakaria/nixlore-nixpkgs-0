From: "Kyle Manna" <kyle@kylemanna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meshcore: Update 2.3.0 -> 2.3.14
Date: Sun, 14 Jun 2026 15:23:39 +0000
Message-ID: <531691.patch.4e1ed7f378bd@nixpkgs.nixlore.dev>
In-Reply-To: <531691@nixpkgs.nixlore.dev>
References: <531691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531691/commits/4e1ed7f378bd2ab142bdf5817044c1566674b44a
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fetch the upstream release tag and remove the obsolete test patch.
- Release notes:
  https://github.com/meshcore-dev/meshcore_py/releases/tag/v2.3.14
- Validate without local patches: all 192 tests pass, along with
  import and metadata checks.
---
 .../development/python-modules/meshcore/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/meshcore/default.nix b/pkgs/development/python-modules/meshcore/default.nix
index 0858e8f42a4f..ac14e0af1f8d 100644
--- a/pkgs/development/python-modules/meshcore/default.nix
+++ b/pkgs/development/python-modules/meshcore/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   hatchling,
@@ -20,24 +19,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meshcore";
-  version = "2.3.0";
+  version = "2.3.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore_py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vz2LQaP44Yojf9h2rSBvKRjW99IOj7C5MxqQnIUoIRE=";
+    hash = "sha256-+k3jEiYVKkHPdFYcjaAS/MennI1lFMKE5CuZ+8Kayjc=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/meshcore-dev/meshcore_py/pull/71
-      url = "https://github.com/meshcore-dev/meshcore_py/commit/9294e574739844e0e291b972b40e1a0a40149e47.patch";
-      hash = "sha256-Ufr+5rDDO32W6dtD7wEU34iLJai3H0dBCEtLS5j4u/0=";
-    })
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
