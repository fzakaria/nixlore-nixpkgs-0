From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdm-backend: remove superfluous pythonOlder
Date: Tue, 13 Jan 2026 13:30:41 +0000
Message-ID: <479686.patch.1e44c075170d@nixpkgs.nixlore.dev>
In-Reply-To: <479686@nixpkgs.nixlore.dev>
References: <479686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479686/commits/1e44c075170d7c680a579b5e3dac3bc731069e2d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdm-backend/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
index a30a0c5b9479..481f79690c61 100644
--- a/pkgs/development/python-modules/pdm-backend/default.nix
+++ b/pkgs/development/python-modules/pdm-backend/default.nix
@@ -1,12 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
-  # propagates
-  importlib-metadata,
-
   # tests
   editables,
   gitMinimal,
@@ -29,8 +25,6 @@ buildPythonPackage rec {
 
   env.PDM_BUILD_SCM_VERSION = version;
 
-  dependencies = lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
-
   pythonImportsCheck = [ "pdm.backend" ];
 
   nativeCheckInputs = [
