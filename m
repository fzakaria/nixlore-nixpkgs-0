From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.beanhub-import: 1.3.0 -> 1.4.1
Date: Sun, 20 Sep 2026 23:09:24 +0000
Message-ID: <565366.patch.f7eb1619a7f7@nixpkgs.nixlore.dev>
In-Reply-To: <565366@nixpkgs.nixlore.dev>
References: <565366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565366/commits/f7eb1619a7f7b2d32b239f7259db04a84648d559
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LaunchPlatform/beanhub-import/releases/tag/1.4.1

Assisted-by: Cursor Grok 4.6
Co-authored-by: Cursor <cursoragent@cursor.com>
---
 .../python-modules/beanhub-import/default.nix            | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beanhub-import/default.nix b/pkgs/development/python-modules/beanhub-import/default.nix
index 696cf6c0d7f0..ee5ff24a7379 100644
--- a/pkgs/development/python-modules/beanhub-import/default.nix
+++ b/pkgs/development/python-modules/beanhub-import/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "beanhub-import";
-  version = "1.3.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LaunchPlatform";
     repo = "beanhub-import";
     tag = version;
-    hash = "sha256-0Or83zod1RIx7Dm+3+EuyV8gP4Ip3ziOuS2if0ThzAQ=";
+    hash = "sha256-TlRqIaxUeyNJHyH3FBNJLTroG3NRGUacY5ZrnaBaAb4=";
   };
 
   build-system = [ hatchling ];
@@ -44,6 +44,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = [
+    # Requires pytest-benchmark
+    "tests/benchmark"
+  ];
+
   pythonImportsCheck = [ "beanhub_import" ];
 
   meta = {
