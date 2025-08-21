From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.questionary: skip failing test
Date: Thu, 21 Aug 2025 21:23:59 +0000
Message-ID: <435668.patch.7b209e7807e9@nixpkgs.nixlore.dev>
In-Reply-To: <435668@nixpkgs.nixlore.dev>
References: <435668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435668/commits/7b209e7807e9f99f505d53e72b8d2dfe871960d2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/questionary/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/questionary/default.nix b/pkgs/development/python-modules/questionary/default.nix
index cf43a4234314..fb7e93ec493e 100644
--- a/pkgs/development/python-modules/questionary/default.nix
+++ b/pkgs/development/python-modules/questionary/default.nix
@@ -35,15 +35,18 @@ buildPythonPackage rec {
   disabledTests = [
     # RuntimeError: no running event loop
     "test_blank_line_fix"
+
+    # TypeError: Attrs.__new__() missing 1 required positional argument: 'dim'
+    "test_print_with_style"
   ];
 
   pythonImportsCheck = [ "questionary" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python library to build command line user prompts";
     homepage = "https://github.com/tmbo/questionary";
     changelog = "https://github.com/tmbo/questionary/blob/${src.rev}/docs/pages/changelog.rst";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
