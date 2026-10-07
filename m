From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.docx2python: 3.6.2 -> 3.7.1
Date: Wed, 07 Oct 2026 18:13:07 +0000
Message-ID: <571450.patch.3e3f2412ae16@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/3e3f2412ae161e1bcfa34dbbd551a8ed6e7911ac
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ShayHill/docx2python/blob/3.7.1/CHANGELOG.md
---
 .../python-modules/docx2python/default.nix      | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/docx2python/default.nix b/pkgs/development/python-modules/docx2python/default.nix
index 948b363ae038..b55f25b6331f 100644
--- a/pkgs/development/python-modules/docx2python/default.nix
+++ b/pkgs/development/python-modules/docx2python/default.nix
@@ -4,29 +4,30 @@
   fetchFromGitHub,
   lxml,
   paragraphs,
-  setuptools,
-  setuptools-scm,
   pytestCheckHook,
   types-lxml,
   typing-extensions,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "docx2python";
-  version = "3.6.2";
+  version = "3.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ShayHill";
     repo = "docx2python";
     tag = finalAttrs.version;
-    hash = "sha256-1/v8slL7EYwXM8ybcJKIdjLBKNBxHgdF4gQHDYyJg6w=";
+    hash = "sha256-ctMx5UpQr8QEzB0+CahmGN2PdbFrEzoJ4Tu8LGi3GMM=";
   };
 
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.25,<0.12.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [
     lxml
