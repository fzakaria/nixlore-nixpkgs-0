From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updog: 1.4 -> 2.0.1
Date: Tue, 30 Dec 2025 05:29:20 +0000
Message-ID: <475232.patch.6108020753c0@nixpkgs.nixlore.dev>
In-Reply-To: <475232@nixpkgs.nixlore.dev>
References: <475232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475232/commits/6108020753c03ccb5e1f7854f3d8549e4da3f51e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sc0tfree/updog/releases/tag/v2.0.1

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/up/updog/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/up/updog/package.nix b/pkgs/by-name/up/updog/package.nix
index af3b627f4c4b..a44177b54e7a 100644
--- a/pkgs/by-name/up/updog/package.nix
+++ b/pkgs/by-name/up/updog/package.nix
@@ -7,26 +7,32 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "updog";
-  version = "1.4";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sc0tfree";
     repo = "updog";
-    tag = version;
-    hash = "sha256-e6J4Cbe9ZRb+nDMi6uxwP2ZggbNDyKysQC+IcKCDtIw=";
+    tag = "v${version}";
+    hash = "sha256-EFAqxlKrQ9HBMHBdmstY+RZPqK0kWY5Ws6WMFHlMyM0=";
   };
 
   build-system = [
-    python3Packages.setuptools
+    python3Packages.poetry-core
   ];
 
   dependencies = with python3Packages; [
     colorama
     flask
+    flask-cors
     flask-httpauth
-    werkzeug
     pyopenssl
+    werkzeug
+  ];
+
+  pythonRelaxDeps = [
+    "pyopenssl"
+    "flask-cors"
   ];
 
   nativeCheckInputs = [ versionCheckHook ];
@@ -38,7 +44,7 @@ python3Packages.buildPythonApplication rec {
     description = "Replacement for Python's SimpleHTTPServer";
     mainProgram = "updog";
     homepage = "https://github.com/sc0tfree/updog";
-    changelog = "https://github.com/sc0tfree/updog/releases/tag/${version}";
+    changelog = "https://github.com/sc0tfree/updog/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
