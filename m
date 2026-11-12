From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.pythonnet: drop pycparser from dependencies
Date: Thu, 12 Nov 2026 21:38:59 +0000
Message-ID: <587386.patch.ef783179943d@nixpkgs.nixlore.dev>
In-Reply-To: <587386@nixpkgs.nixlore.dev>
References: <587386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587386/commits/ef783179943d8cad62dbe867dd5641b158cefcf5
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not declare it; it is only imported by the
tools/geninterop/geninterop.py developer script.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/pythonnet/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index 72eaa851927b..057d35b2df04 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   pythonAtLeast,
   pytestCheckHook,
-  pycparser,
   psutil,
   dotnet-sdk_10,
   buildDotnetModule,
@@ -57,10 +56,7 @@ buildPythonPackage {
 
   nativeBuildInputs = [ dotnet-sdk_10 ];
 
-  dependencies = [
-    pycparser
-    clr-loader
-  ];
+  dependencies = [ clr-loader ];
 
   pytestFlags = [
     # Run tests using .NET Core, Mono is unsupported for now due to find_library problem in clr-loader
