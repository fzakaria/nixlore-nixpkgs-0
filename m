From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.playwright-stealth: cleanup
Date: Sat, 06 Sep 2025 18:17:16 +0000
Message-ID: <440730.patch.1852d3a90358@nixpkgs.nixlore.dev>
In-Reply-To: <440730@nixpkgs.nixlore.dev>
References: <440730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440730/commits/1852d3a90358b27eb3d9b278fe18f2ea5bc1e3e9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/playwright-stealth/default.nix   | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/playwright-stealth/default.nix b/pkgs/development/python-modules/playwright-stealth/default.nix
index c5b3bd825a6d..ac9634c921db 100644
--- a/pkgs/development/python-modules/playwright-stealth/default.nix
+++ b/pkgs/development/python-modules/playwright-stealth/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   playwright,
-  pythonOlder,
   setuptools,
 }:
 
@@ -12,8 +11,6 @@ buildPythonPackage {
   version = "1.0.6-unstable-2023-09-11";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "AtuboDad";
     repo = "playwright_stealth";
@@ -22,19 +19,19 @@ buildPythonPackage {
     hash = "sha256-ZWmuVwjEgrPmfxjvws3TdocW6tyNH++fyRfKQ0oJ6bo=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ playwright ];
+  dependencies = [ playwright ];
 
   # Tests require Chromium binary
   doCheck = false;
 
   pythonImportsCheck = [ "playwright_stealth" ];
 
-  meta = with lib; {
+  meta = {
     description = "Playwright stealth";
     homepage = "https://github.com/AtuboDad/playwright_stealth";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
