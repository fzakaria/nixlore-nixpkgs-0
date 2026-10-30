From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.fasttransform: 0.0.2 -> 0.0.5
Date: Fri, 30 Oct 2026 09:01:55 +0000
Message-ID: <580874.patch.160e1abbc87a@nixpkgs.nixlore.dev>
In-Reply-To: <580874@nixpkgs.nixlore.dev>
References: <580874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580874/commits/160e1abbc87ab7eeccc0fcf144efad54414f64de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AnswerDotAI/fasttransform/blob/0.0.5/CHANGELOG.md
---
 .../python-modules/fasttransform/default.nix    | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/fasttransform/default.nix b/pkgs/development/python-modules/fasttransform/default.nix
index fb173c6beaa9..c5ea515c7708 100644
--- a/pkgs/development/python-modules/fasttransform/default.nix
+++ b/pkgs/development/python-modules/fasttransform/default.nix
@@ -14,28 +14,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fasttransform";
-  version = "0.0.2";
+  version = "0.0.5";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fasttransform";
     tag = finalAttrs.version;
-    hash = "sha256-d41645xOXkFv4rjFBfOXepYHGbYiCbHN2O30aePVVxM=";
+    hash = "sha256-hGIbUzKW1HevBPUeh536nRoO2d48yPweurj4ozYxLr4=";
   };
 
-  # pkg_resources used to come with setuptools but was removed
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail \
-        "from pkg_resources import parse_version" \
-        "from packaging.version import parse as parse_version"
-  '';
-
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     fastcore
