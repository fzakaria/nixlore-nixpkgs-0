From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.pyportainer: 1.0.12 -> 1.0.14
Date: Fri, 14 Nov 2025 22:43:58 +0000
Message-ID: <461743.patch.ee86b01c34ab@nixpkgs.nixlore.dev>
In-Reply-To: <461743@nixpkgs.nixlore.dev>
References: <461743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461743/commits/ee86b01c34ab6e3d64dd9b4080fee535d3b610f5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erwindouna/pyportainer/releases/tag/v1.0.14
---
 .../python-modules/pyportainer/default.nix          | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index e1f6d3bc459c..a3d20498dd38 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -3,7 +3,6 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   mashumaro,
   orjson,
@@ -16,24 +15,16 @@
 
 buildPythonPackage rec {
   pname = "pyportainer";
-  version = "1.0.12";
+  version = "1.0.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyportainer";
     tag = "v${version}";
-    hash = "sha256-goTYZhv/+4o2/SMOqANMnR3u4YxwDJVcvT0pz8MT7M8=";
+    hash = "sha256-5ARTHT5NmRBMOMVRPWAICdScAGUbkebtLyJqUW195Mw=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "remove-mkdocs-from-dependencies.patch";
-      url = "https://github.com/erwindouna/pyportainer/commit/8ed65c3870ff368465267e9bf2cda441b7b28994.patch";
-      hash = "sha256-3FE8NngAajIt8lDjG//sDPULq8mZ0f53iVemJ2xJ4MQ=";
-    })
-  ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
