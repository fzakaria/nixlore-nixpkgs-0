From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] memtree: 0-unstable-2025-06-10 -> 0.1.0-unstable-2025-06-10
Date: Wed, 07 Oct 2026 18:13:25 +0000
Message-ID: <571450.patch.f28dbb65daaa@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/f28dbb65daaa0c987f7ddeae35422ccdd0950a45
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtree/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/memtree/package.nix b/pkgs/by-name/me/memtree/package.nix
index d504eb29970e..e2a6728e4c48 100644
--- a/pkgs/by-name/me/memtree/package.nix
+++ b/pkgs/by-name/me/memtree/package.nix
@@ -5,9 +5,9 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication rec {
   pname = "memtree";
-  version = "0-unstable-2025-06-10";
+  version = "0.1.0-unstable-2025-06-10";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -20,13 +20,9 @@ python3Packages.buildPythonApplication {
     postFetch = "rm -r $out/.* $out/flake.* $out/bors.toml";
   };
 
-  build-system = with python3Packages; [
-    poetry-core
-  ];
+  build-system = with python3Packages; [ poetry-core ];
 
-  dependencies = with python3Packages; [
-    rich
-  ];
+  dependencies = with python3Packages; [ rich ];
 
   nativeCheckInputs = with python3Packages; [
     hypothesis
@@ -34,6 +30,7 @@ python3Packages.buildPythonApplication {
   ];
 
   pytestFlags = [ "-v" ];
+
   pythonImportsCheck = [ "memtree" ];
 
   passthru.updateScript = nix-update-script {
