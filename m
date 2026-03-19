From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mkdocs-simple-blog: enable tests
Date: Thu, 19 Mar 2026 21:28:06 +0000
Message-ID: <501425.patch.1258e5916dfb@nixpkgs.nixlore.dev>
In-Reply-To: <501425@nixpkgs.nixlore.dev>
References: <501425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501425/commits/1258e5916dfb79859ca4a1518025588fdd8b653f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-simple-blog/default.nix         | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index b631b1f365a4..af5a3a47e9aa 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   mkdocs,
   poetry-core,
+  pytestCheckHook,
+  pytest-cov-stub,
 }:
 buildPythonPackage rec {
   pname = "mkdocs-simple-blog";
@@ -23,8 +25,10 @@ buildPythonPackage rec {
     mkdocs
   ];
 
-  # This package has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
 
   pythonImportsCheck = [ "mkdocs_simple_blog" ];
 
