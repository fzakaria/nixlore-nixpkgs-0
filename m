From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jupyter-themes: cleanup
Date: Sun, 30 Aug 2026 12:03:07 +0000
Message-ID: <557993.patch.e8ba8673962b@nixpkgs.nixlore.dev>
In-Reply-To: <557993@nixpkgs.nixlore.dev>
References: <557993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557993/commits/e8ba8673962b3f54f39b7dc62509986262dec391
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-themes/default.nix   | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-themes/default.nix b/pkgs/development/python-modules/jupyter-themes/default.nix
index 19c7fcce2d07..b1ed3c7c944f 100644
--- a/pkgs/development/python-modules/jupyter-themes/default.nix
+++ b/pkgs/development/python-modules/jupyter-themes/default.nix
@@ -2,13 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   lesscpy,
   matplotlib,
   notebook,
-  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyter-themes";
   version = "0.20.0";
   pyproject = true;
@@ -16,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dunovank";
     repo = "jupyter-themes";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AWbUXMOA6k2LpZtcJOPxTZb1oL5vLDbBq4aEhXWvy9M=";
   };
 
@@ -30,12 +34,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jupyterthemes" ];
 
+  # No tests
+  doCheck = false;
+
   meta = {
     description = "Theme-ify your Jupyter Notebooks!";
     homepage = "https://github.com/dunovank/jupyter-themes";
-    changelog = "https://github.com/dunovank/jupyter-themes/blob/v${version}/CHANGES.md";
+    changelog = "https://github.com/dunovank/jupyter-themes/blob/${finalAttrs.src.rev}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jherland ];
     mainProgram = "jupyter-theme";
   };
-}
+})
