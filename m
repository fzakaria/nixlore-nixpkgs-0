From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python: unsloth: 2025.9.4 -> 2025.12.5
Date: Fri, 19 Dec 2025 13:12:38 +0000
Message-ID: <472377.patch.161af4d42b00@nixpkgs.nixlore.dev>
In-Reply-To: <472377@nixpkgs.nixlore.dev>
References: <472377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472377/commits/161af4d42b00c6db594481eb2434a085537b0d8a
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/unsloth/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
index 9b6fa8befe4b..b9bb6b4ed27b 100644
--- a/pkgs/development/python-modules/unsloth/default.nix
+++ b/pkgs/development/python-modules/unsloth/default.nix
@@ -53,16 +53,22 @@ in
 
 buildPythonPackage rec {
   pname = "unsloth";
-  version = "2025.9.4";
+  version = "2025.12.5";
   pyproject = true;
 
   # Tags on the GitHub repo don't match
   src = fetchPypi {
     pname = "unsloth";
     inherit version;
-    hash = "sha256-aT/RS48hBMZT1ab1Rx1lpSMi6yyEzJCASzDAP0d6ixA=";
+    hash = "sha256-z1BzWLgwLrsAmTD7E7SLYadfLv7+5U7s/9ach2Z2EoE=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'requires = ["setuptools==80.9.0", "setuptools-scm==9.2.0"]' \
+                'requires = ["setuptools", "setuptools-scm"]'
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
@@ -96,6 +102,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "datasets"
     "protobuf"
+    "trl"
     "transformers"
     "torch"
   ];
