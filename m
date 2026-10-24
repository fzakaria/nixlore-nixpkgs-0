From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.autoflake: modernize
Date: Sat, 24 Oct 2026 08:56:30 +0000
Message-ID: <578214.patch.fbe22fdfc3e5@nixpkgs.nixlore.dev>
In-Reply-To: <578214@nixpkgs.nixlore.dev>
References: <578214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578214/commits/fbe22fdfc3e53000d444e690c982a317e74152bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autoflake/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
index d49af440eb7b..1d0d1c4a2e8d 100644
--- a/pkgs/development/python-modules/autoflake/default.nix
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -6,6 +6,7 @@
   pyflakes,
   pytestCheckHook,
 }:
+
 buildPythonPackage rec {
   pname = "autoflake";
   version = "2.4.0";
@@ -16,9 +17,9 @@ buildPythonPackage rec {
     hash = "sha256-73xJbZvOnSzvBJ8k5ILR0wkMN/vUTl6F37ANs8eO4Ww=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [ pyflakes ];
+  dependencies = [ pyflakes ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -31,9 +32,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Tool to remove unused imports and unused variables";
-    mainProgram = "autoflake";
     homepage = "https://github.com/myint/autoflake";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yuriaisaka ];
+    mainProgram = "autoflake";
   };
 }
