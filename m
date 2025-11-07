From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.htmldate: modernize
Date: Fri, 07 Nov 2025 22:20:17 +0000
Message-ID: <459590.patch.c9d159af9e79@nixpkgs.nixlore.dev>
In-Reply-To: <459590@nixpkgs.nixlore.dev>
References: <459590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459590/commits/c9d159af9e79248a8a28062f576de813eef4df93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/htmldate/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/htmldate/default.nix b/pkgs/development/python-modules/htmldate/default.nix
index 830b271a5e7a..b6664646514a 100644
--- a/pkgs/development/python-modules/htmldate/default.nix
+++ b/pkgs/development/python-modules/htmldate/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  backports-datetime-fromisoformat,
   buildPythonPackage,
   charset-normalizer,
   dateparser,
@@ -9,7 +8,6 @@
   lxml,
   pytestCheckHook,
   python-dateutil,
-  pythonOlder,
   setuptools,
   urllib3,
 }:
@@ -19,8 +17,6 @@ buildPythonPackage rec {
   version = "1.9.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "adbar";
     repo = "htmldate";
@@ -45,13 +41,11 @@ buildPythonPackage rec {
       faust-cchardet
       urllib3
     ]
-    ++ lib.optionals (pythonOlder "3.11") [ backports-datetime-fromisoformat ]
     ++ urllib3.optional-dependencies.brotli;
     all = [
       faust-cchardet
       urllib3
     ]
-    ++ lib.optionals (pythonOlder "3.11") [ backports-datetime-fromisoformat ]
     ++ urllib3.optional-dependencies.brotli;
   };
 
