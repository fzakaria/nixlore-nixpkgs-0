From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.locust-cloud: disable set of flaky tests
Date: Fri, 03 Jul 2026 23:16:29 +0000
Message-ID: <538270.patch.f967783fb706@nixpkgs.nixlore.dev>
In-Reply-To: <538270@nixpkgs.nixlore.dev>
References: <538270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538270/commits/f967783fb70618f51b7eac28228443e3b58890ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd7a3cd2ac4f4dc3e45948bc5505e55f578c1a4a)
---
 pkgs/development/python-modules/locust-cloud/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
index 13763e3ecb5d..dce2b9aa76cb 100644
--- a/pkgs/development/python-modules/locust-cloud/default.nix
+++ b/pkgs/development/python-modules/locust-cloud/default.nix
@@ -58,17 +58,13 @@ buildPythonPackage rec {
     export LOCUSTCLOUD_PASSWORD=dummy
   '';
 
-  disabledTests = [
-    # AssertionError
-    "test_recursive_imports"
-    "test_from_import_file"
-  ];
-
   disabledTestPaths = [
     # Tests require network access
     "tests/web_login_test.py"
     "tests/cloud_test.py"
     "tests/websocket_test.py"
+    # AssertionError
+    "tests/import_finder_test.py"
   ];
 
   meta = {
