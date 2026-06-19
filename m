From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.udtools: 0.2.7 -> 0.2.8; enable tests
Date: Fri, 19 Jun 2026 05:15:51 +0000
Message-ID: <533186.patch.b95a54281d05@nixpkgs.nixlore.dev>
In-Reply-To: <533186@nixpkgs.nixlore.dev>
References: <533186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533186/commits/b95a54281d05a452aec2dd56569a2bfe8ec575fd
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/udtools/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/udtools/default.nix b/pkgs/development/python-modules/udtools/default.nix
index 5f85c78baf29..80fdab794762 100644
--- a/pkgs/development/python-modules/udtools/default.nix
+++ b/pkgs/development/python-modules/udtools/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   python,
   setuptools,
+  pytestCheckHook,
   # dependencies
   regex,
   udapi,
@@ -12,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "udtools";
-  version = "0.2.7";
+  version = "0.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "UniversalDependencies";
     repo = "tools";
     tag = "py${finalAttrs.version}";
-    hash = "sha256-P1gx6JRq1oWCXzB2uO/eCrw8ZgJ+0Y/0cvlLtj+X7SY=";
+    hash = "sha256-PeMIjxHU99HHNwT/D6UiS5HqxXj66ngRTYfA1xn9uOw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/udtools";
@@ -31,9 +32,8 @@ buildPythonPackage (finalAttrs: {
     regex
   ];
 
-  # pycheck tests are not enabled because they try to import packages/types
-  # that I can't seem to find anywhere on the internet.
-  # https://github.com/UniversalDependencies/tools/issues/158
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "udtools" ];
 
   passthru.updateScript = nix-update-script {
