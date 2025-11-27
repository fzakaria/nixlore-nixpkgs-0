From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.succulent: 0.4.2 -> 0.4.3
Date: Thu, 27 Nov 2025 22:42:06 +0000
Message-ID: <465757.patch.6d58ed174f52@nixpkgs.nixlore.dev>
In-Reply-To: <465757@nixpkgs.nixlore.dev>
References: <465757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465757/commits/6d58ed174f527ffb7e771ce8d91671c367eaf88a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/firefly-cpp/succulent/releases/tag/0.4.3
(cherry picked from commit a8f51370afd3386645eed84da8a45b50ef56fa1a)
---
 pkgs/development/python-modules/succulent/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/succulent/default.nix b/pkgs/development/python-modules/succulent/default.nix
index 09fa33ea2d2b..02fbfd792c2d 100644
--- a/pkgs/development/python-modules/succulent/default.nix
+++ b/pkgs/development/python-modules/succulent/default.nix
@@ -9,25 +9,23 @@
   pyyaml,
   poetry-core,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "succulent";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "firefly-cpp";
     repo = "succulent";
     tag = version;
-    hash = "sha256-3cqU1iYxvMyx0hCVl6r4RZARpsWNckXZgeBNq0kokuw=";
+    hash = "sha256-e2F2g8NfMyAfiHPUq8KRs99pu7yEZTpWraxhsAZXE4Q=";
   };
 
   pythonRelaxDeps = [
     "flask"
+    "lxml"
     "numpy"
   ];
 
@@ -50,7 +48,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Collect POST requests";
     homepage = "https://github.com/firefly-cpp/succulent";
-    changelog = "https://github.com/firefly-cpp/succulent/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/firefly-cpp/succulent/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ firefly-cpp ];
   };
