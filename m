From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.numpy: re-enable not failing anymore test
Date: Mon, 24 Aug 2026 18:09:36 +0000
Message-ID: <556143.patch.057316eaf15d@nixpkgs.nixlore.dev>
In-Reply-To: <556143@nixpkgs.nixlore.dev>
References: <556143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556143/commits/057316eaf15d10c1ce4567a1e9a9a7c1adcd354a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was fixed upstream in https://github.com/numpy/numpy/pull/30596
---
 pkgs/development/python-modules/numpy/2.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index 1c713aa89257..075a3b941868 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -148,8 +148,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # Tries to import numpy.distutils.msvccompiler, removed in setuptools 74.0
-    "test_api_importable"
   ]
   ++ lib.optionals (pythonAtLeast "3.13") [
     # https://github.com/numpy/numpy/issues/26713
