From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/39] python3Packages.db-dtypes: ignore numpy deprecations
Date: Thu, 02 Jul 2026 11:07:03 +0000
Message-ID: <537770.patch.7b84adab8225@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/7b84adab8225effbf6f3bd98abe401ac9fedd809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/db-dtypes/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/db-dtypes/default.nix b/pkgs/development/python-modules/db-dtypes/default.nix
index c2bb9a49595a..4393f725aafe 100644
--- a/pkgs/development/python-modules/db-dtypes/default.nix
+++ b/pkgs/development/python-modules/db-dtypes/default.nix
@@ -45,6 +45,10 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [ "db_dtypes" ];
 
   meta = {
