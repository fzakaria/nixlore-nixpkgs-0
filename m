From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.md2pdf: 3.1.1 -> 5.0.0
Date: Sun, 22 Nov 2026 01:35:51 +0000
Message-ID: <591553.patch.a611c9557688@nixpkgs.nixlore.dev>
In-Reply-To: <591553@nixpkgs.nixlore.dev>
References: <591553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591553/commits/a611c95576880579aef3fa080ba21625624f7f2e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmaupetit/md2pdf/compare/v3.1.1...v5.0.0

Changelog: https://github.com/jmaupetit/md2pdf/blob/v5.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/md2pdf/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/md2pdf/default.nix b/pkgs/development/python-modules/md2pdf/default.nix
index c898ab22b992..c88e63531596 100644
--- a/pkgs/development/python-modules/md2pdf/default.nix
+++ b/pkgs/development/python-modules/md2pdf/default.nix
@@ -18,18 +18,27 @@
 
 buildPythonPackage rec {
   pname = "md2pdf";
-  version = "3.1.1";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmaupetit";
     repo = "md2pdf";
     tag = "v${version}";
-    hash = "sha256-EZIiuyy2FhHgpCh95/KbYfQpxyPQfDHnB/Q5yo2xVac=";
+    hash = "sha256-Q6RZ1eKKhraDJnOqRuK9fCSIIRxeFYZKecGx+ehbziU=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/test_cli.py \
+      --replace-fail "': path '" "': Path '"
+  '';
+
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [
+    "weasyprint"
+  ];
+
   dependencies = [
     jinja2
     markdown
