From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.lmfit: no with lib; in meta
Date: Sun, 20 Jul 2025 10:01:16 +0000
Message-ID: <426868.patch.2bc23a428196@nixpkgs.nixlore.dev>
In-Reply-To: <426868@nixpkgs.nixlore.dev>
References: <426868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426868/commits/2bc23a4281965c8598358f676b92cb061de9f572
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmfit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
index 697d120dd744..9825021c6e2e 100644
--- a/pkgs/development/python-modules/lmfit/default.nix
+++ b/pkgs/development/python-modules/lmfit/default.nix
@@ -58,11 +58,11 @@ buildPythonPackage rec {
 
   disabledTests = [ "test_check_ast_errors" ];
 
-  meta = with lib; {
+  meta = {
     description = "Least-Squares Minimization with Bounds and Constraints";
     homepage = "https://lmfit.github.io/lmfit-py/";
     changelog = "https://github.com/lmfit/lmfit-py/releases/tag/${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ nomeata ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nomeata ];
   };
 }
