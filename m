From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python314Packages.dill: disable
Date: Tue, 18 Nov 2025 01:09:38 +0000
Message-ID: <462746.patch.4b36437c8bb9@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/4b36437c8bb9b1845b6495ad5b0eaeb6032db8a4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing test and upstream is not ready for 3.14.
---
 pkgs/development/python-modules/dill/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
index 30ba3551f269..03fc031da56e 100644
--- a/pkgs/development/python-modules/dill/default.nix
+++ b/pkgs/development/python-modules/dill/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   python,
-  pythonOlder,
+  pythonAtLeast,
   setuptools,
 
   # passthru tests
@@ -16,7 +16,8 @@ buildPythonPackage rec {
   version = "0.4.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  # https://github.com/uqfoundation/dill/issues/586
+  disabled = pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "uqfoundation";
