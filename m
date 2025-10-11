From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyiceberg: fix pytestFlags to skip correct warning
Date: Sat, 11 Oct 2025 12:31:14 +0000
Message-ID: <450984.patch.b896ef63682f@nixpkgs.nixlore.dev>
In-Reply-To: <450984@nixpkgs.nixlore.dev>
References: <450984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450984/commits/b896ef63682f1bd0bf96cdd4394dacd9f3f979e9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyiceberg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index 35b4028a6db3..5009e11a1647 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -212,7 +212,7 @@ buildPythonPackage rec {
 
   pytestFlags = [
     # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x7ffe7c6f4220>
-    "-Wignore::pytest.PytestUnraisableExceptionWarning"
+    "-Wignore::ResourceWarning"
   ];
 
   disabledTestPaths = [
