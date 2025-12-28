From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dirigera: 1.2.4 -> 1.2.5
Date: Sun, 28 Dec 2025 10:59:08 +0000
Message-ID: <474775.patch.826cebfe48cb@nixpkgs.nixlore.dev>
In-Reply-To: <474775@nixpkgs.nixlore.dev>
References: <474775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474775/commits/826cebfe48cbe51f1a52cf772e68200ba636268d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Leggin/dirigera/releases/tag/1.2.5
---
 pkgs/development/python-modules/dirigera/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dirigera/default.nix b/pkgs/development/python-modules/dirigera/default.nix
index 2f5faa833929..dc6af39b87a1 100644
--- a/pkgs/development/python-modules/dirigera/default.nix
+++ b/pkgs/development/python-modules/dirigera/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pydantic,
   pytestCheckHook,
-  pythonOlder,
   requests,
   setuptools,
   websocket-client,
@@ -12,15 +11,13 @@
 
 buildPythonPackage rec {
   pname = "dirigera";
-  version = "1.2.4";
+  version = "1.2.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "Leggin";
     repo = "dirigera";
-    tag = "v${version}";
+    tag = version;
     hash = "sha256-xFiAhlNbl20MPFNkl8J4vx+KgvINYS3P5EAQxc620/k=";
   };
 
@@ -39,10 +36,9 @@ buildPythonPackage rec {
   meta = {
     description = "Module for controlling the IKEA Dirigera Smart Home Hub";
     homepage = "https://github.com/Leggin/dirigera";
-    changelog = "https://github.com/Leggin/dirigera/releases/tag/v${version}";
+    changelog = "https://github.com/Leggin/dirigera/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "generate-token";
-    broken = lib.versionOlder pydantic.version "2";
   };
 }
