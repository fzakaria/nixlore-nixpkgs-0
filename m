From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.voip-utils: 0.3.5 -> 0.4.0
Date: Sat, 04 Jul 2026 22:50:21 +0000
Message-ID: <538525.patch.d7a978afee7f@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/d7a978afee7fbe7e114a35b9076b80bf6a791488
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/voip-utils/blob/v0.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/voip-utils/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/voip-utils/default.nix b/pkgs/development/python-modules/voip-utils/default.nix
index 8bc955822ca7..ead77fa7f2a7 100644
--- a/pkgs/development/python-modules/voip-utils/default.nix
+++ b/pkgs/development/python-modules/voip-utils/default.nix
@@ -3,20 +3,20 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  opuslib,
+  opuslib-next,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "voip-utils";
-  version = "0.3.5";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "voip-utils";
     tag = "v${version}";
-    hash = "sha256-/HSbtP9UAGOs4aZmdinijCMe16HtBH7YuhFM7h158lc=";
+    hash = "sha256-kvuNqiBjcDQ53X6LbnOp2WNh8QOu+ExjhfgKWBoSsH0=";
   };
 
   postPatch = ''
@@ -26,9 +26,9 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "opuslib" ];
+  pythonRelaxDeps = [ "opuslib-next" ];
 
-  dependencies = [ opuslib ];
+  dependencies = [ opuslib-next ];
 
   pythonImportsCheck = [ "voip_utils" ];
 
