From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.conda: 26.1.0 -> 26.5.0
Date: Thu, 21 May 2026 19:22:01 +0000
Message-ID: <522767.patch.7063c12f4f25@nixpkgs.nixlore.dev>
In-Reply-To: <522767@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767/commits/7063c12f4f2565049d065c2348a188510a27467a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/conda/conda/blob/main/CHANGELOG.md

diff: https://github.com/conda/conda/compare/26.1.1...26.5.0
---
 pkgs/development/python-modules/conda/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
index dce5a4cf2458..0173ce5552e5 100644
--- a/pkgs/development/python-modules/conda/default.nix
+++ b/pkgs/development/python-modules/conda/default.nix
@@ -28,7 +28,7 @@
 buildPythonPackage rec {
   __structuredAttrs = true;
   pname = "conda";
-  version = "26.1.0";
+  version = "26.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "conda";
     repo = "conda";
     tag = version;
-    hash = "sha256-u3xxaSNfPocAjzvzEhKNijsa2lR4xiMSpWHP4MTnBzQ=";
+    hash = "sha256-x6p9CaityAO8NYiKLGUbu3Lk5C/mVmMmdqP4OpfSkNs=";
   };
 
   build-system = [
@@ -44,6 +44,8 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
+  pythonRelaxDeps = [ "ruamel-yaml" ];
+
   dependencies = [
     archspec
     conda-libmamba-solver
