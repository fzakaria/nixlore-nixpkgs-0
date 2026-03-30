From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvlx: 0.2.30 -> 0.2.32
Date: Mon, 30 Mar 2026 07:19:27 +0000
Message-ID: <504915.patch.3db852706fbc@nixpkgs.nixlore.dev>
In-Reply-To: <504915@nixpkgs.nixlore.dev>
References: <504915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504915/commits/3db852706fbc4f13418d56c8b2d17a443dd3a2ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Julius2342/pyvlx/compare/0.2.30...0.2.32

Changelog: https://github.com/Julius2342/pyvlx/releases/tag/0.2.32
---
 pkgs/development/python-modules/pyvlx/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyvlx/default.nix b/pkgs/development/python-modules/pyvlx/default.nix
index 4398d8d6ab16..92d0b6f5b8d6 100644
--- a/pkgs/development/python-modules/pyvlx/default.nix
+++ b/pkgs/development/python-modules/pyvlx/default.nix
@@ -1,40 +1,35 @@
 {
   lib,
   buildPythonPackage,
+  deprecated,
   fetchFromGitHub,
   pytestCheckHook,
   pyyaml,
   setuptools,
   setuptools-scm,
-  typing-extensions,
   zeroconf,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvlx";
-  version = "0.2.30";
+  version = "0.2.32";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Julius2342";
     repo = "pyvlx";
     tag = finalAttrs.version;
-    hash = "sha256-owrWYBAb/5JAangGwt56gdjJf99C3i04IiKAh1P/MYY=";
+    hash = "sha256-ArNWXvYZ/eZWPUvV8z/+6WsAcm5MTnKblMrUFj51JhM=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools-scm>=8.0" "setuptools-scm"
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
   ];
 
   dependencies = [
+    deprecated
     pyyaml
-    typing-extensions
     zeroconf
   ];
 
