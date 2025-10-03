From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python313Packages.yara-x: modernize
Date: Fri, 03 Oct 2025 07:57:50 +0000
Message-ID: <448168.patch.19cb164cda33@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/19cb164cda33d65c98d13f9eb3795ee10aca7103
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated changelog URL to reflect correct version tag.
---
 pkgs/development/python-modules/yara-x/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yara-x/default.nix b/pkgs/development/python-modules/yara-x/default.nix
index e0438541c9ac..1423429fc08f 100644
--- a/pkgs/development/python-modules/yara-x/default.nix
+++ b/pkgs/development/python-modules/yara-x/default.nix
@@ -3,17 +3,15 @@
   buildPythonPackage,
   rustPlatform,
   fetchFromGitHub,
-  pythonOlder,
   pytestCheckHook,
   pkgs,
 }:
+
 buildPythonPackage rec {
   pname = "yara-x";
   version = "1.8.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara-x";
@@ -42,7 +40,7 @@ buildPythonPackage rec {
   meta = {
     description = "Official Python library for YARA-X";
     homepage = "https://github.com/VirusTotal/yara-x/tree/main/py";
-    changelog = "https://github.com/VirusTotal/yara-x/tree/v${version}/py";
+    changelog = "https://github.com/VirusTotal/yara-x/tree/${src.tag}/py";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ivyfanchiang ];
   };
