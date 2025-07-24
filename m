From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.unidecode: 1.3.8 -> 1.4.0
Date: Thu, 24 Jul 2025 21:14:26 +0000
Message-ID: <428158.patch.576771e90b78@nixpkgs.nixlore.dev>
In-Reply-To: <428158@nixpkgs.nixlore.dev>
References: <428158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428158/commits/576771e90b781a046a513f5328bafd9d0f420ec8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/avian2/unidecode/blob/unidecode-1.4.0/ChangeLog
---
 .../python-modules/unidecode/default.nix        | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/unidecode/default.nix b/pkgs/development/python-modules/unidecode/default.nix
index 53b16a0c12f6..8b017a243aca 100644
--- a/pkgs/development/python-modules/unidecode/default.nix
+++ b/pkgs/development/python-modules/unidecode/default.nix
@@ -3,22 +3,20 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "unidecode";
-  version = "1.3.8";
+  version = "1.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "avian2";
     repo = "unidecode";
-    rev = "refs/tags/${pname}-${version}";
-    hash = "sha256-OoJSY+dNNISyVwKuRboMH7Je8nYFKxus2c4v3VsmyRE=";
+    tag = "unidecode-${version}";
+    hash = "sha256-CPogyDw8B1Xd3Bt6W9OaImVt+hFQsir16mnSYk8hFWQ=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -27,6 +25,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "unidecode" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "unidecode-(.*)"
+    ];
+  };
+
   meta = with lib; {
     description = "ASCII transliterations of Unicode text";
     mainProgram = "unidecode";
