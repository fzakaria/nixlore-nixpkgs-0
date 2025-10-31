From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyportainer: 1.0.10 -> 1.0.12
Date: Fri, 31 Oct 2025 15:26:23 +0000
Message-ID: <457274.patch.2666dd43f552@nixpkgs.nixlore.dev>
In-Reply-To: <457274@nixpkgs.nixlore.dev>
References: <457274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457274/commits/2666dd43f552a0c2dc63d5fc0917a305b9bd8874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/pyportainer/compare/v1.0.10...v1.0.12

Changelog: https://github.com/erwindouna/pyportainer/releases/tag/v1.0.11
           https://github.com/erwindouna/pyportainer/releases/tag/v1.0.12
---
 .../python-modules/pyportainer/default.nix          | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index 1b44bf2482eb..e1f6d3bc459c 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -3,6 +3,7 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   mashumaro,
   orjson,
@@ -15,16 +16,24 @@
 
 buildPythonPackage rec {
   pname = "pyportainer";
-  version = "1.0.10";
+  version = "1.0.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyportainer";
     tag = "v${version}";
-    hash = "sha256-8wMh41fmeRhZ5kTrBqeZWy8VxJhnKxAlAp3wk732+M4=";
+    hash = "sha256-goTYZhv/+4o2/SMOqANMnR3u4YxwDJVcvT0pz8MT7M8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "remove-mkdocs-from-dependencies.patch";
+      url = "https://github.com/erwindouna/pyportainer/commit/8ed65c3870ff368465267e9bf2cda441b7b28994.patch";
+      hash = "sha256-3FE8NngAajIt8lDjG//sDPULq8mZ0f53iVemJ2xJ4MQ=";
+    })
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
