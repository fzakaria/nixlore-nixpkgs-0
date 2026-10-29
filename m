From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pykdebugparser: 1.2.7 -> 1.10.0
Date: Thu, 29 Oct 2026 04:18:53 +0000
Message-ID: <580378.patch.d672ab49ecde@nixpkgs.nixlore.dev>
In-Reply-To: <580378@nixpkgs.nixlore.dev>
References: <580378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580378/commits/d672ab49ecde4a84d3e1ef48d87bb380fabe02f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matan1008/pykdebugparser/compare/v1.2.7...v1.10.0

Changelog: https://github.com/matan1008/pykdebugparser/releases/tag/v1.10.0
---
 .../python-modules/pykdebugparser/default.nix    | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pykdebugparser/default.nix b/pkgs/development/python-modules/pykdebugparser/default.nix
index d4bf97311283..d35774093871 100644
--- a/pkgs/development/python-modules/pykdebugparser/default.nix
+++ b/pkgs/development/python-modules/pykdebugparser/default.nix
@@ -1,33 +1,35 @@
 {
   buildPythonPackage,
+  bytestruct,
   click,
-  construct,
   fetchFromGitHub,
   lib,
-  pygments,
   pytestCheckHook,
   setuptools,
+  setuptools-scm,
   termcolor,
 }:
 
 buildPythonPackage rec {
   pname = "pykdebugparser";
-  version = "1.2.7";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matan1008";
     repo = "pykdebugparser";
     tag = "v${version}";
-    hash = "sha256-V6WyFsPcjiBUJ+Amc3xk0GwdHzwakRizB/dPnSXT6vo=";
+    hash = "sha256-yu0QOZVwRnY/aA4Q6eWqgr1y3QuIRuUEfjXLC7jIKPk=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
+    bytestruct
     click
-    construct
-    pygments
     termcolor
   ];
 
