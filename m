From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] python3Packages.zope-filerepresentation: 6.1 -> 7.0
Date: Sun, 26 Oct 2025 01:34:31 +0000
Message-ID: <455685.patch.ae5242001a61@nixpkgs.nixlore.dev>
In-Reply-To: <455685@nixpkgs.nixlore.dev>
References: <455685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455685/commits/ae5242001a61246c212a1542ec924b85d0e7a523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zope.filerepresentation/compare/6.1...7.0

Changelog: https://github.com/zopefoundation/zope.filerepresentation/blob/7.0/CHANGES.rst
---
 .../python-modules/zope-filerepresentation/default.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zope-filerepresentation/default.nix b/pkgs/development/python-modules/zope-filerepresentation/default.nix
index bd5fcb23d63e..72757227cd69 100644
--- a/pkgs/development/python-modules/zope-filerepresentation/default.nix
+++ b/pkgs/development/python-modules/zope-filerepresentation/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage rec {
   pname = "zope-filerepresentation";
-  version = "6.1";
+  version = "7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.filerepresentation";
     tag = version;
-    hash = "sha256-6J4munk2yyZ6e9rpU2Op+Gbf0OXGI6GpHjmpUZVRjsY=";
+    hash = "sha256-VWi00b7m+aKwkg/Gfzo5fJWMqdMqgowBpkqsYcEO2gY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools <= 75.6.0" setuptools
+      --replace-fail "setuptools ==" "setuptools >="
   '';
 
   build-system = [ setuptools ];
