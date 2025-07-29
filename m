From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cleanit: 0.4.8 -> 0.4.9
Date: Tue, 29 Jul 2025 07:05:53 +0000
Message-ID: <429285.patch.41677158261f@nixpkgs.nixlore.dev>
In-Reply-To: <429285@nixpkgs.nixlore.dev>
References: <429285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429285/commits/41677158261f7cafaa8fbcf73a3f6cc3b573b849
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cleanit/default.nix         | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cleanit/default.nix b/pkgs/development/python-modules/cleanit/default.nix
index 7ce39e3392a5..931bc897bd7c 100644
--- a/pkgs/development/python-modules/cleanit/default.nix
+++ b/pkgs/development/python-modules/cleanit/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
-  nix-update-script,
 
   # build dependencies
   poetry-core,
@@ -23,16 +22,16 @@
 
 buildPythonPackage rec {
   pname = "cleanit";
-  version = "0.4.8";
+  version = "0.4.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "cleanit";
-    rev = version;
-    hash = "sha256-z1QAWWm+yg/pRCQfPqGbL0EFFT9UwqIkwhmjUuRHyuk=";
+    tag = version;
+    hash = "sha256-5fzBcOr6PGp847S7qLsXgYKxPcGW4mM5B5QNBSvH7BM=";
   };
 
   build-system = [ poetry-core ];
@@ -47,16 +46,19 @@ buildPythonPackage rec {
     pyyaml
   ];
 
+  pythonRelaxDeps = [
+    "click"
+    "jsonschema"
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "cleanit" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Command line tool that helps you to keep your subtitles clean";
     homepage = "https://github.com/ratoaq2/cleanit";
-    changelog = "https://github.com/ratoaq2/cleanit/releases/tag/${version}";
+    changelog = "https://github.com/ratoaq2/cleanit/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ eljamm ];
     mainProgram = "cleanit";
