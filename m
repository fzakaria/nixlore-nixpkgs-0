From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.pythonnet: enable on Python 3.14
Date: Thu, 12 Nov 2026 21:39:01 +0000
Message-ID: <587386.patch.a9ad1be37455@nixpkgs.nixlore.dev>
In-Reply-To: <587386@nixpkgs.nixlore.dev>
References: <587386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587386/commits/a9ad1be374558ccb3d3cf566245bb85fd31b5671
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cap mirrored 3.0.5's requires-python <3.14. 3.2.1 declares
>=3.11,<3.16 and supports Python 3.14 since 3.1.0; the build and tests
pass on Python 3.14.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/pythonnet/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index 057d35b2df04..85788807922c 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  pythonAtLeast,
   pytestCheckHook,
   psutil,
   dotnet-sdk_10,
@@ -36,8 +35,6 @@ in
 buildPythonPackage {
   inherit pname version src;
 
-  disabled = pythonAtLeast "3.14";
-
   pyproject = true;
 
   # Upstream's commented-out CoreCLR hint targets net6.0, which the .NET 10 SDK can't run
