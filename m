From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/64] python3Packages.hnswlib: use unittestFlags
Date: Fri, 09 Oct 2026 10:55:57 +0000
Message-ID: <572090.patch.59cd13e51cad@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/59cd13e51cadfb1bc089d45d17c5802175677513
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hnswlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hnswlib/default.nix b/pkgs/development/python-modules/hnswlib/default.nix
index f3196685d3bd..c8cfea93f707 100644
--- a/pkgs/development/python-modules/hnswlib/default.nix
+++ b/pkgs/development/python-modules/hnswlib/default.nix
@@ -20,9 +20,9 @@ buildPythonPackage {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [
-    "tests/python"
-    "--pattern 'bindings_test*.py'"
+  unittestFlags = [
+    "--start-directory=tests/python"
+    "--pattern=bindings_test*.py"
   ];
 
   pythonImportsCheck = [ "hnswlib" ];
