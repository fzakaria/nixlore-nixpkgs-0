From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/89] python3Packages.onedrive-personal-sdk: 0.1.2 -> 0.1.4
Date: Wed, 04 Mar 2026 22:29:34 +0000
Message-ID: <496714.patch.acb6969d3680@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714/commits/acb6969d3680ea4e6edbae63673f4b9837af89aa
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/onedrive-personal-sdk/compare/v0.1.2...v0.1.4

Changelog: https://github.com/zweckj/onedrive-personal-sdk/releases/tag/v0.1.4
---
 .../python-modules/onedrive-personal-sdk/default.nix        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onedrive-personal-sdk/default.nix b/pkgs/development/python-modules/onedrive-personal-sdk/default.nix
index dcf1b15dae83..4854875efc38 100644
--- a/pkgs/development/python-modules/onedrive-personal-sdk/default.nix
+++ b/pkgs/development/python-modules/onedrive-personal-sdk/default.nix
@@ -4,19 +4,20 @@
   fetchFromGitHub,
   lib,
   mashumaro,
+  numpy,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "onedrive-personal-sdk";
-  version = "0.1.2";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "onedrive-personal-sdk";
     tag = "v${version}";
-    hash = "sha256-EiIDxgfYqumHdLskF1LJGelQ2omXbuHZ/+qyVy1SZZU=";
+    hash = "sha256-+TfBc8SPzeVIXnocOZBvVd4LI37+fQBaKvnDz7X2iqo=";
   };
 
   build-system = [ setuptools ];
@@ -24,6 +25,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     mashumaro
+    numpy
   ];
 
   pythonImportsCheck = [ "onedrive_personal_sdk" ];
