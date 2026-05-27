From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffusers: 0.36.0 -> 0.38.0
Date: Wed, 27 May 2026 17:53:04 +0000
Message-ID: <524942.patch.f9928938a6ad@nixpkgs.nixlore.dev>
In-Reply-To: <524942@nixpkgs.nixlore.dev>
References: <524942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524942/commits/f9928938a6adca1684da96eb07aec3e7c6580392
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/diffusers/compare/v0.36.0...v0.38.0

Changelog: https://github.com/huggingface/diffusers/releases/tag/v0.38.0
(cherry picked from commit 94a8a565c0418a10e4a2a4eb474cd243ad34915a)
---
 pkgs/development/python-modules/diffusers/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index ff7c61692b96..34a5b3ae63a6 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -45,18 +45,22 @@
 
 buildPythonPackage rec {
   pname = "diffusers";
-  version = "0.36.0";
+  version = "0.38.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "diffusers";
     tag = "v${version}";
-    hash = "sha256-bDGiY1PR3JilEzkynUGE5IwDA+bgVQWW1jpGEfftI3U=";
+    hash = "sha256-FyXQJh4i/m9lAD2Sz45YWc+KIFMA+xQLb3ErudO9voY=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "safetensors"
+  ];
+
   dependencies = [
     filelock
     huggingface-hub
