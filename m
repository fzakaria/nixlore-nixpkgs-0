From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.platformdirs: 4.3.8 -> 4.5.0
Date: Wed, 15 Oct 2025 18:09:14 +0000
Message-ID: <452330.patch.6b37b1747972@nixpkgs.nixlore.dev>
In-Reply-To: <452330@nixpkgs.nixlore.dev>
References: <452330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452330/commits/6b37b1747972abe0747f934804ec285f6aa9e8a5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/platformdirs/compare/4.3.8...4.5.0

Changelog: https://github.com/tox-dev/platformdirs/releases/tag/4.4.0
           https://github.com/tox-dev/platformdirs/releases/tag/4.5.0
---
 .../python-modules/platformdirs/default.nix      | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
index 80d109154203..6ea5d6b7361e 100644
--- a/pkgs/development/python-modules/platformdirs/default.nix
+++ b/pkgs/development/python-modules/platformdirs/default.nix
@@ -12,16 +12,14 @@
 
 buildPythonPackage rec {
   pname = "platformdirs";
-  version = "4.3.8";
+  version = "4.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
-    owner = "platformdirs";
+    owner = "tox-dev";
     repo = "platformdirs";
     tag = version;
-    hash = "sha256-ePaEpsBkTomRX+RJsed8aJtefl5WCW/N9IT8ae4+ln4=";
+    hash = "sha256-ESXp9I6SL13BdsQLCUcfS8kwqayURCEguhINnK6Dd6k=";
   };
 
   build-system = [
@@ -37,11 +35,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "platformdirs" ];
 
-  meta = with lib; {
+  meta = {
     description = "Module for determining appropriate platform-specific directories";
     homepage = "https://platformdirs.readthedocs.io/";
-    changelog = "https://github.com/platformdirs/platformdirs/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    changelog = "https://github.com/tox-dev/platformdirs/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
