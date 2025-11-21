From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.lnkparse3: modernize
Date: Fri, 21 Nov 2025 04:22:10 +0000
Message-ID: <463637.patch.1585cbb2eccb@nixpkgs.nixlore.dev>
In-Reply-To: <463637@nixpkgs.nixlore.dev>
References: <463637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463637/commits/1585cbb2eccb10e346e0b0f1c1352814424fb23e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lnkparse3/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lnkparse3/default.nix b/pkgs/development/python-modules/lnkparse3/default.nix
index b3ccbbf267a2..6748c54eb69f 100644
--- a/pkgs/development/python-modules/lnkparse3/default.nix
+++ b/pkgs/development/python-modules/lnkparse3/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   setuptools,
 }:
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "1.5.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "Matmaus";
     repo = "LnkParse3";
@@ -33,7 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Windows Shortcut file (LNK) parser";
     homepage = "https://github.com/Matmaus/LnkParse3";
-    changelog = "https://github.com/Matmaus/LnkParse3/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/Matmaus/LnkParse3/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
