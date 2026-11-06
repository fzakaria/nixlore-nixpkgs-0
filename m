From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.python-openevse-http: 1.5.0 -> 1.8.0
Date: Fri, 06 Nov 2026 01:24:11 +0000
Message-ID: <583840.patch.537e69a12232@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/537e69a12232ee087ac7b64dc7f86190be5a1311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/firstof9/python-openevse-http/compare/1.5.0...1.8.0

Changelog: https://github.com/firstof9/python-openevse-http/releases/tag/1.8.0
---
 .../python-modules/python-openevse-http/default.nix        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-openevse-http/default.nix b/pkgs/development/python-modules/python-openevse-http/default.nix
index 58be6d2b0996..dabe9bec3e3c 100644
--- a/pkgs/development/python-modules/python-openevse-http/default.nix
+++ b/pkgs/development/python-modules/python-openevse-http/default.nix
@@ -14,19 +14,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-openevse-http";
-  version = "1.5.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firstof9";
     repo = "python-openevse-http";
     tag = finalAttrs.version;
-    hash = "sha256-l4/ZeIi6em5Dmp7O15Wg4brd4J2kTsIxSqLSGFS/Ihs=";
+    hash = "sha256-5PGRmUP6f7/dis4H1Am//LvIO8OpDCGx773i4H+B3Ls=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools-scm>=10.1.1" setuptools_scm
+      --replace-fail "setuptools>=84.0.0" setuptools \
+      --replace-fail "setuptools-scm>=10.3.4" setuptools_scm
   '';
 
   build-system = [
