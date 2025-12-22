From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] python313Packages.pysigma-pipeline-windows: 1.2.0 -> 2.0.0
Date: Mon, 22 Dec 2025 19:31:13 +0000
Message-ID: <473396.patch.56b30b7dd580@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/56b30b7dd5809446a3d444c6f9632c39c9ebba1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma-pipeline-windows/compare/v1.2.0...v2.0.0

Changelog: https://github.com/SigmaHQ/pySigma-pipeline-windows/releases/tag/v2.0.0
---
 .../pysigma-pipeline-windows/default.nix          | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-pipeline-windows/default.nix b/pkgs/development/python-modules/pysigma-pipeline-windows/default.nix
index 9b7e000c22c5..f41fe5419e79 100644
--- a/pkgs/development/python-modules/pysigma-pipeline-windows/default.nix
+++ b/pkgs/development/python-modules/pysigma-pipeline-windows/default.nix
@@ -5,21 +5,18 @@
   poetry-core,
   pysigma,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pysigma-pipeline-windows";
-  version = "1.2.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.8";
+  version = "2.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-pipeline-windows";
     tag = "v${version}";
-    hash = "sha256-Ss0OMd8urCYQUlvsm/m8Kz0jY4pVSEoZuLxs1JLWxQA=";
+    hash = "sha256-2S4vWneBNKq/FwhDs4Iref9hvEbcqvG/MOSTMYd7crU=";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -33,8 +30,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to support Windows service pipeline for pySigma";
     homepage = "https://github.com/SigmaHQ/pySigma-pipeline-windows";
-    changelog = "https://github.com/SigmaHQ/pySigma-pipeline-windows/releases/tag/v${version}";
-    license = with lib.licenses; [ lgpl21Only ];
-    maintainers = with lib.maintainers; [ fab ];
+    changelog = "https://github.com/SigmaHQ/pySigma-pipeline-windows/releases/tag/${src.tag}";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ fab ];
   };
 }
