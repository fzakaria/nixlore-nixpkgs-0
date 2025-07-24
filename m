From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyosohotwaterapi: clean-up
Date: Thu, 24 Jul 2025 18:57:13 +0000
Message-ID: <428129.patch.d1815feee49c@nixpkgs.nixlore.dev>
In-Reply-To: <428129@nixpkgs.nixlore.dev>
References: <428129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428129/commits/d1815feee49cfcc40323671724197ec3e153232f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyosohotwaterapi/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyosohotwaterapi/default.nix b/pkgs/development/python-modules/pyosohotwaterapi/default.nix
index a92dfc256dd2..9ba2348636ff 100644
--- a/pkgs/development/python-modules/pyosohotwaterapi/default.nix
+++ b/pkgs/development/python-modules/pyosohotwaterapi/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   loguru,
   numpy,
-  pythonOlder,
   setuptools,
   unasync,
   urllib3,
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "1.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "osohotwateriot";
     repo = "apyosohotwaterapi";
@@ -25,9 +22,6 @@ buildPythonPackage rec {
     hash = "sha256-GFjA1RtJC2bxSoH2TIZwEdSAvpteYBTbsS81hhp4Y3E=";
   };
 
-  # https://github.com/osohotwateriot/apyosohotwaterapi/pull/3
-  pythonRemoveDeps = [ "pre-commit" ];
-
   build-system = [
     setuptools
     unasync
