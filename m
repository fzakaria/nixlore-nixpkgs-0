From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3.pkgs.nox: use writableTmpDirAsHomeHook
Date: Thu, 14 Aug 2025 22:33:35 +0000
Message-ID: <433810.patch.1ca9ac0b6215@nixpkgs.nixlore.dev>
In-Reply-To: <433810@nixpkgs.nixlore.dev>
References: <433810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433810/commits/1ca9ac0b6215959786874aaabdfe7f585dca7c1b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nox/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index b22a79fe7383..6bb39ea3985e 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -16,6 +16,7 @@
 
   # tests
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 
   # passthru
   tox,
@@ -64,12 +65,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "nox" ];
 
   disabledTests = [
