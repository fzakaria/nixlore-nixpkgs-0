From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-structlog: 9.1.1 -> 10.0.0
Date: Fri, 13 Mar 2026 01:17:39 +0000
Message-ID: <499432.patch.44280d5f426b@nixpkgs.nixlore.dev>
In-Reply-To: <499432@nixpkgs.nixlore.dev>
References: <499432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499432/commits/44280d5f426bfb7901c876cc286a4f1933e0901e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-structlog/default.nix          | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-structlog/default.nix b/pkgs/development/python-modules/django-structlog/default.nix
index fb06e13cf991..55f207871db1 100644
--- a/pkgs/development/python-modules/django-structlog/default.nix
+++ b/pkgs/development/python-modules/django-structlog/default.nix
@@ -5,22 +5,19 @@
   setuptools,
   python,
   pkgs,
-  pythonOlder,
 }:
 buildPythonPackage rec {
   pname = "django-structlog";
-  version = "9.1.1";
+  version = "10.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jrobichaud";
     repo = "django-structlog";
     tag = version;
-    hash = "sha256-SEigOdlXZtfLAgRgGkv/eDNDAiiHd7YthRJ/H6e1v5U=";
+    hash = "sha256-BNZ+nk2NK5x2YsTDZjH5BVizXAyLZhKp8zRvkWi068k=";
   };
 
-  disabled = pythonOlder "3.9";
-
   dependencies = with python.pkgs; [
     colorama
     django
@@ -72,6 +69,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Structured Logging for Django";
     homepage = "https://github.com/jrobichaud/django-structlog";
