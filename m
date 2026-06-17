From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.meteo-lt-pkg: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:52:45 +0000
Message-ID: <532778.patch.694bc89ebc86@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/694bc89ebc86b2e3a170ec1e9a8494a4b7bda87a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meteo-lt-pkg/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/meteo-lt-pkg/default.nix b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
index dd1639485fce..8b9cc97c733f 100644
--- a/pkgs/development/python-modules/meteo-lt-pkg/default.nix
+++ b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
@@ -22,6 +23,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [
     aiohttp
   ];
