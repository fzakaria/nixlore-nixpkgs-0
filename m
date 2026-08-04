From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/40] python3Packages.oslo-db: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:42 +0000
Message-ID: <549305.patch.e28dd1a8ffa2@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/e28dd1a8ffa246b4e3166dba4ad997d7a9956ec2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-db/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-db/default.nix b/pkgs/development/python-modules/oslo-db/default.nix
index 076232d045ad..e5819a12714b 100644
--- a/pkgs/development/python-modules/oslo-db/default.nix
+++ b/pkgs/development/python-modules/oslo-db/default.nix
@@ -15,7 +15,7 @@
   setuptools,
   sqlalchemy,
   stevedore,
-  stestr,
+  stestrCheckHook,
   testresources,
   testscenarios,
 }:
@@ -51,18 +51,12 @@ buildPythonPackage rec {
     aiosqlite
     oslo-context
     oslotest
-    stestr
+    stestrCheckHook
     psycopg2
     testresources
     testscenarios
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "oslo_db" ];
 
   meta = {
