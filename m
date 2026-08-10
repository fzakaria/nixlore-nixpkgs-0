From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-jquery-js: format to pyproject
Date: Mon, 10 Aug 2026 17:30:40 +0000
Message-ID: <551205.patch.99863205bf56@nixpkgs.nixlore.dev>
In-Reply-To: <551205@nixpkgs.nixlore.dev>
References: <551205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551205/commits/99863205bf561639e278bf66f5a59605bbef47d1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/django-jquery-js/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-jquery-js/default.nix b/pkgs/development/python-modules/django-jquery-js/default.nix
index f8aeaa570eb9..eef8b3940a07 100644
--- a/pkgs/development/python-modules/django-jquery-js/default.nix
+++ b/pkgs/development/python-modules/django-jquery-js/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromBitbucket,
   django,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-jquery-js";
   version = "3.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromBitbucket {
     owner = "tim_heap";
@@ -17,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-TzMo31jFhcvlrmq2TJgQyds9n8eATaChnyhnQ7bwdzs=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ django ];
 
   pythonImportsCheck = [ "jquery" ];
