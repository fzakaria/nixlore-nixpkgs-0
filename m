From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioacaia: 0.1.16 -> 0.1.17
Date: Fri, 26 Sep 2025 10:25:15 +0000
Message-ID: <446304.patch.a36e45ddcffd@nixpkgs.nixlore.dev>
In-Reply-To: <446304@nixpkgs.nixlore.dev>
References: <446304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446304/commits/a36e45ddcffdd3b73bf1e0e38eb5cfd59097562a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zweckj/aioacaia/releases/tag/v0.1.17
---
 pkgs/development/python-modules/aioacaia/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioacaia/default.nix b/pkgs/development/python-modules/aioacaia/default.nix
index 30d5b0fc3eed..8d79e3d5b98c 100644
--- a/pkgs/development/python-modules/aioacaia/default.nix
+++ b/pkgs/development/python-modules/aioacaia/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   bleak,
+  bleak-retry-connector,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -9,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "aioacaia";
-  version = "0.1.16";
+  version = "0.1.17";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -18,12 +19,15 @@ buildPythonPackage rec {
     owner = "zweckj";
     repo = "aioacaia";
     tag = "v${version}";
-    hash = "sha256-7b5ZIrChMVPGREg7M+O8m2RDJGKgdTcEcGpTF6KBy1k=";
+    hash = "sha256-y9NSHiB66ICR+qJcLOdddnkm+f5hd9Zbqamr1UCzdlk=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ bleak ];
+  dependencies = [
+    bleak
+    bleak-retry-connector
+  ];
 
   # Module only has a homebrew tests
   doCheck = false;
@@ -33,7 +37,7 @@ buildPythonPackage rec {
   meta = {
     description = "Async implementation of pyacaia";
     homepage = "https://github.com/zweckj/aioacaia";
-    changelog = "https://github.com/zweckj/aioacaia/releases/tag/v${version}";
+    changelog = "https://github.com/zweckj/aioacaia/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
