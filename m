From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.pymssql: migrate to finalAttrs
Date: Sun, 15 Feb 2026 06:06:58 +0000
Message-ID: <490581.patch.ce808a2b1c04@nixpkgs.nixlore.dev>
In-Reply-To: <490581@nixpkgs.nixlore.dev>
References: <490581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490581/commits/ce808a2b1c04086b33774b452f91201de81fac62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymssql/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
index 377b5293ca30..903ed6c66b65 100644
--- a/pkgs/development/python-modules/pymssql/default.nix
+++ b/pkgs/development/python-modules/pymssql/default.nix
@@ -13,7 +13,8 @@
   sqlalchemy,
   tomli,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "pymssql";
   version = "2.3.13";
   pyproject = true;
@@ -21,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pymssql";
     repo = "pymssql";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-UOb1gULAg5mNPiOiqcGpZ0Ux3f2Kz204gQ3Xn8fJFfA=";
   };
 
@@ -52,10 +53,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pymssql" ];
 
   meta = {
-    changelog = "https://github.com/pymssql/pymssql/blob/v${version}/ChangeLog.rst";
+    changelog = "https://github.com/pymssql/pymssql/blob/${finalAttrs.src.tag}/ChangeLog.rst";
     description = "Simple database interface for Python that builds on top of FreeTDS to provide a Python DB-API (PEP-249) interface to Microsoft SQL Server";
     homepage = "https://github.com/pymssql/pymssql";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.sith-lord-vader ];
   };
-}
+})
