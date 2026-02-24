From: "whoomee" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inscriptis: fix build-system
Date: Tue, 24 Feb 2026 17:27:38 +0000
Message-ID: <493722.patch.45795ef3cf40@nixpkgs.nixlore.dev>
In-Reply-To: <493722@nixpkgs.nixlore.dev>
References: <493722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493722/commits/45795ef3cf403bdd34200687c052bb849f1444f6
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inscriptis/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inscriptis/default.nix b/pkgs/development/python-modules/inscriptis/default.nix
index c07234e0ae06..57318a912e09 100644
--- a/pkgs/development/python-modules/inscriptis/default.nix
+++ b/pkgs/development/python-modules/inscriptis/default.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   lxml,
   fastapi,
   httpx,
   pytestCheckHook,
+  pytest-cov-stub,
   requests,
 }:
 
@@ -22,7 +23,7 @@ buildPythonPackage rec {
     hash = "sha256-m1LZiGu79I9fMQXtL1MuzHxUd6KSwuc87Edkt9sp0DE=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     lxml
@@ -33,8 +34,11 @@ buildPythonPackage rec {
     fastapi
     httpx
     pytestCheckHook
+    pytest-cov-stub
   ];
 
+  pythonRelaxDeps = [ "lxml" ];
+
   pythonImportsCheck = [ "inscriptis" ];
 
   meta = {
