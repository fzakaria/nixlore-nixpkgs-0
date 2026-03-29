From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfposter: 0.8.1 -> 0.9.1
Date: Sun, 29 Mar 2026 21:24:40 +0000
Message-ID: <504818.patch.b22c7a3795bf@nixpkgs.nixlore.dev>
In-Reply-To: <504818@nixpkgs.nixlore.dev>
References: <504818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504818/commits/b22c7a3795bf04df5f95b78b4606514aa1406df6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- renamed by upstream from pdftools.pdfposter to pdfposter
- no longer depends on old version of pypdf

(cherry picked from commit c9d8364bfd32485312562fe6ee21859a78b86625)
---
 pkgs/by-name/pd/pdfposter/package.nix | 40 ++++++++-------------------
 1 file changed, 11 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/pd/pdfposter/package.nix b/pkgs/by-name/pd/pdfposter/package.nix
index 98162fdc054d..d710f848c068 100644
--- a/pkgs/by-name/pd/pdfposter/package.nix
+++ b/pkgs/by-name/pd/pdfposter/package.nix
@@ -1,44 +1,26 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
 }:
-let
-  localPython = python3.override {
-    self = localPython;
-    packageOverrides = self: super: {
-      # Can be removed once this is merged
-      # https://gitlab.com/pdftools/pdfposter/-/merge_requests/7
-      pypdf2 = super.pypdf2.overridePythonAttrs (oldAttrs: rec {
-        version = "2.11.1";
-        format = "setuptools";
-        pyproject = null;
-        src = fetchPypi {
-          pname = "PyPDF2";
-          inherit version;
-          hash = "sha256-PHut1RLCFxHrF4nC6tv5YnkonA+URS7lSoZHO/vv1zI=";
-        };
-      });
-    };
-  };
-in
-with localPython.pkgs;
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "pdfposter";
-  version = "0.8.1";
-  format = "setuptools";
+  version = "0.9.1";
+  pyproject = true;
+
+  build-system = with python3Packages; [ setuptools ];
 
-  propagatedBuildInputs = [ pypdf2 ];
+  dependencies = with python3Packages; [ pypdf ];
 
   src = fetchPypi {
-    pname = "pdftools.pdfposter";
+    pname = "pdfposter";
     inherit version;
-    hash = "sha256-yWFtHgVKAWs4dRlSk8t8cB2KBJeBOa0Frh3BLR9txS0=";
+    hash = "sha256-Y5gUrHI470vsORETxkpf3WH5YXgdIeTZvSb3v/UgD24=";
   };
 
   pythonImportsCheck = [
-    "pdftools.pdfposter"
-    "pdftools.pdfposter.cmd"
+    "pdfposter"
+    "pdfposter.cmd"
   ];
 
   meta = {
