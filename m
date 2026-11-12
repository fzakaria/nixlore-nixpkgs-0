From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.clr-loader: use build-system and dependencies
Date: Thu, 12 Nov 2026 21:38:57 +0000
Message-ID: <587386.patch.f1300c461427@nixpkgs.nixlore.dev>
In-Reply-To: <587386@nixpkgs.nixlore.dev>
References: <587386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587386/commits/f1300c461427cef0291b2e401eb2ea177ebc1905
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's build-system only requires setuptools and setuptools_scm, so
wheel is not needed.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/clr-loader/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index 9ec47968a7ed..2581bef1079a 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -7,7 +7,6 @@
   dotnetCorePackages,
   setuptools,
   setuptools-scm,
-  wheel,
   buildDotnetModule,
   cffi,
 }:
@@ -61,14 +60,14 @@ buildPythonPackage {
 
   buildInputs = dotnetCorePackages.sdk_10_0.packages ++ dotnet-build.nugetDeps;
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
-    dotnetCorePackages.sdk_10_0
   ];
 
-  propagatedBuildInputs = [ cffi ];
+  nativeBuildInputs = [ dotnetCorePackages.sdk_10_0 ];
+
+  dependencies = [ cffi ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
