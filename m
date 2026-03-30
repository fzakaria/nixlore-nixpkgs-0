From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotractive: 1.0.0 -> 1.0.1
Date: Mon, 30 Mar 2026 05:15:51 +0000
Message-ID: <504896.patch.f362b3e89653@nixpkgs.nixlore.dev>
In-Reply-To: <504896@nixpkgs.nixlore.dev>
References: <504896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504896/commits/f362b3e89653142fb329dc0a98ea9b94cb5271b5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zhulik/aiotractive/compare/v1.0.0...v1.0.1

Changelog: https://github.com/zhulik/aiotractive/releases/tag/v1.0.1
---
 pkgs/development/python-modules/aiotractive/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotractive/default.nix b/pkgs/development/python-modules/aiotractive/default.nix
index a61b92a87d14..b42628aa409c 100644
--- a/pkgs/development/python-modules/aiotractive/default.nix
+++ b/pkgs/development/python-modules/aiotractive/default.nix
@@ -10,18 +10,22 @@
 
 buildPythonPackage rec {
   pname = "aiotractive";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhulik";
     repo = "aiotractive";
     tag = "v${version}";
-    hash = "sha256-pU6Ugd4l9+oUWJAd1hT3oBPfXK5NEjOg+k3YN52C3B8=";
+    hash = "sha256-DP0dFDXaa0PyaERmhL6dNCOpiNs+N7ojMIapcajfMrk=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "orjson"
+  ];
+
   dependencies = [
     aiohttp
     orjson
