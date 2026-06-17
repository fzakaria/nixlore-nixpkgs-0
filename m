From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.aiotractive: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:52:01 +0000
Message-ID: <532778.patch.978b351bf7d1@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/978b351bf7d105956ece4083340dfea424d5f995
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiotractive/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aiotractive/default.nix b/pkgs/development/python-modules/aiotractive/default.nix
index 2182709658d1..6b026d1d7e6f 100644
--- a/pkgs/development/python-modules/aiotractive/default.nix
+++ b/pkgs/development/python-modules/aiotractive/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   orjson,
+  pyprojectVersionPatchHook,
   setuptools,
   yarl,
 }:
@@ -22,6 +23,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   pythonRelaxDeps = [ "orjson" ];
 
   dependencies = [
