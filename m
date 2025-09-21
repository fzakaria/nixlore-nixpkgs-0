From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.airium: 0.2.6 -> 0.2.7
Date: Sun, 21 Sep 2025 07:24:19 +0000
Message-ID: <444879.patch.190a64ef1197@nixpkgs.nixlore.dev>
In-Reply-To: <444879@nixpkgs.nixlore.dev>
References: <444879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444879/commits/190a64ef119743174040f8272dfc2a639e488a38
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/kamichal/airium/-/compare/v0.2.6...0.2.7

Changelog: https://gitlab.com/kamichal/airium/-/blob/v0.2.7/CHANGELOG.md
---
 .../python-modules/airium/default.nix         | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/airium/default.nix b/pkgs/development/python-modules/airium/default.nix
index c433c0066771..56373f8f6cc7 100644
--- a/pkgs/development/python-modules/airium/default.nix
+++ b/pkgs/development/python-modules/airium/default.nix
@@ -9,34 +9,35 @@
 
 buildPythonPackage rec {
   pname = "airium";
-  version = "0.2.6";
+  version = "0.2.7";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "kamichal";
     repo = "airium";
-    rev = "v${version}";
-    hash = "sha256-qAU+rmj2ZHw7KdxVvRyponcPiRcyENfDyW1y9JTiwsY=";
+    tag = "v${version}";
+    hash = "sha256-sXyqGYBjyQ3Ig1idw+omrjj+ElknN9oemzob7NxFppo=";
   };
 
-  propagatedBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     beautifulsoup4
+    pytestCheckHook
   ];
 
-  # tests require internet access, broken in sandbox
   disabledTests = [
+    # Tests require internet access, broken in sandbox
     "test_get_bad_content_type"
     "test_translate_remote_file"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Bidirectional HTML-python translator";
-    mainProgram = "airium";
     homepage = "https://gitlab.com/kamichal/airium";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hulr ];
+    changelog = "https://gitlab.com/kamichal/airium/-/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hulr ];
+    mainProgram = "airium";
   };
 }
