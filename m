From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.owslib:_0.35.0_=E2=86=92_0.36.0?=
Date: Sun, 21 Jun 2026 07:32:03 +0000
Message-ID: <533843.patch.d8d93dcde73c@nixpkgs.nixlore.dev>
In-Reply-To: <533843@nixpkgs.nixlore.dev>
References: <533843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533843/commits/d8d93dcde73c2fbceb75c32b9aeb86b2280fcdd3
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/owslib/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 0d94a61285d2..b92e2655014e 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -14,20 +14,19 @@
 
 buildPythonPackage rec {
   pname = "owslib";
-  version = "0.35.0";
+  version = "0.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "geopython";
     repo = "OWSLib";
     tag = version;
-    hash = "sha256-/5FJai6ad4ZQAK/IhiIuGv4yiBcT/iXFYcbZ+jeCoyI=";
+    hash = "sha256-Of/CSLcNnpTYHRm4toQK4/HXTWNcuEMkW6obWpg96Tc=";
   };
 
   postPatch = ''
-    substituteInPlace tox.ini \
-      --replace-fail "--doctest-modules" "" \
-      --replace-fail "--doctest-glob='tests/**/*.txt'" ""
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools<69" "setuptools"
   '';
 
   build-system = [ setuptools ];
