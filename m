From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.lxml: 6.1.1 -> 6.1.3-1
Date: Thu, 08 Oct 2026 18:09:35 +0000
Message-ID: <571813.patch.4a341bc87a1c@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/4a341bc87a1c72d1ecd0d24e97480b88309cc5e4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxml/lxml/compare/lxml-6.1.1...lxml-6.1.3-1

Changelog: https://github.com/lxml/lxml/blob/lxml-6.1.3-1/CHANGES.txt
---
 pkgs/development/python-modules/lxml/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
index 997fe6504a78..43ebff6e4e3f 100644
--- a/pkgs/development/python-modules/lxml/default.nix
+++ b/pkgs/development/python-modules/lxml/default.nix
@@ -18,16 +18,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxml";
-  version = "6.1.1";
+  version = "6.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lxml";
     repo = "lxml";
-    tag = "lxml-${finalAttrs.version}";
-    hash = "sha256-SRJaegK4PxgK0rdILVp3J92VnjPmExiD2AuMLoGQIbA=";
+    tag = "lxml-${finalAttrs.version}-1";
+    hash = "sha256-n+MBUmoky6VTjU7H6+Gp0mxPeZIwK7uB6/RUOjvq0SU=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "Cython>=3.2.9,<3.3" "Cython>=3.2.9"
+  '';
+
   build-system = [
     cython
     setuptools
