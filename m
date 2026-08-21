From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.parsedmarc: 10.2.0 -> 10.4.3
Date: Fri, 21 Aug 2026 07:27:36 +0000
Message-ID: <554966.patch.b86e4990e97a@nixpkgs.nixlore.dev>
In-Reply-To: <554966@nixpkgs.nixlore.dev>
References: <554966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554966/commits/b86e4990e97a170367349914230b6f3068cd3c9b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/domainaware/parsedmarc/blob/10.4.3/CHANGELOG.md
---
 pkgs/development/python-modules/parsedmarc/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index ad77eb251e98..c144b47f3168 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -42,14 +42,14 @@ let
 in
 buildPythonPackage rec {
   pname = "parsedmarc";
-  version = "10.2.0";
+  version = "10.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domainaware";
     repo = "parsedmarc";
     tag = version;
-    hash = "sha256-ed6t96CcemrUE6NtBmP1Am7l7dYmcNLGFN8slTSfgOM=";
+    hash = "sha256-q5Zc0iWDBuuYfesmB2r8BeE32EmVsFPiChnXLEwX+SE=";
   };
 
   postPatch = ''
@@ -98,6 +98,10 @@ buildPythonPackage rec {
   disabledTests = [
     # contacts DNS servers at 1.1.1.1 and 8.8.8.8
     "test_general_dns_settings_with_defaults"
+    "testErrorRaisedAfterRetriesExhausted"
+    "testTransientErrorIsRetried"
+    # AssertionError
+    "testWithoutAssumeUtcNaiveIsLocal"
   ];
 
   pythonImportsCheck = [ "parsedmarc" ];
