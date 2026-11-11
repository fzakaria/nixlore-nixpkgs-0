From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] python3Packages.llm-tools-datasette: 0.1 -> 0.1.1
Date: Wed, 11 Nov 2026 00:14:15 +0000
Message-ID: <586490.patch.7ba0f66bbea9@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/7ba0f66bbea91e0c6a69609121217758fe290313
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-tools-datasette/default.nix     | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llm-tools-datasette/default.nix b/pkgs/development/python-modules/llm-tools-datasette/default.nix
index f2987d2969b0..be2eb2013fd1 100644
--- a/pkgs/development/python-modules/llm-tools-datasette/default.nix
+++ b/pkgs/development/python-modules/llm-tools-datasette/default.nix
@@ -3,25 +3,29 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  httpx2,
   llm,
   llm-tools-datasette,
 }:
 
 buildPythonPackage rec {
   pname = "llm-tools-datasette";
-  version = "0.1";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-tools-datasette";
     tag = version;
-    hash = "sha256-Us9bPk2qpTlgJqQ0Cl9QdeqW+h8j+pmnkriM0WXEyyA=";
+    hash = "sha256-c+bJtki4ASlx0IwJngIMVJPX03RGPZlnamvXZEbFsXc=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ llm ];
+  dependencies = [
+    httpx2
+    llm
+  ];
 
   # there is only one test that asserts the exact tool output
   doCheck = false;
