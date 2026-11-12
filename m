From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.clr-loader: enable on Python 3.14
Date: Thu, 12 Nov 2026 21:39:00 +0000
Message-ID: <587386.patch.97e127c1a52c@nixpkgs.nixlore.dev>
In-Reply-To: <587386@nixpkgs.nixlore.dev>
References: <587386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587386/commits/97e127c1a52cb642130e7062ff34c364a4f1ea12
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream declares requires-python >=3.10 with no upper bound, and the
build and tests pass on Python 3.14.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/clr-loader/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index c31b672025ab..9dfdb99bf1d0 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchPypi,
   buildPythonPackage,
-  pythonAtLeast,
   pytestCheckHook,
   dotnetCorePackages,
   setuptools,
@@ -50,8 +49,6 @@ buildPythonPackage {
     postPatch
     ;
 
-  disabled = pythonAtLeast "3.14";
-
   pyproject = true;
 
   buildInputs = dotnetCorePackages.sdk_10_0.packages ++ dotnet-build.nugetDeps;
