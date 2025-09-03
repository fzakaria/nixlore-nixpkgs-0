From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greynoise: fix build
Date: Wed, 03 Sep 2025 12:20:22 +0000
Message-ID: <439835.patch.ce2252d6434a@nixpkgs.nixlore.dev>
In-Reply-To: <439835@nixpkgs.nixlore.dev>
References: <439835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439835/commits/ce2252d6434acf88d618ab4aaeaf830efd305a8c
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greynoise/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greynoise/default.nix b/pkgs/development/python-modules/greynoise/default.nix
index 935b0220e619..0b9631179569 100644
--- a/pkgs/development/python-modules/greynoise/default.nix
+++ b/pkgs/development/python-modules/greynoise/default.nix
@@ -9,6 +9,7 @@
   click-default-group,
   click-repl,
   dict2xml,
+  hatchling,
   jinja2,
   more-itertools,
   requests,
@@ -21,7 +22,7 @@
 buildPythonPackage rec {
   pname = "greynoise";
   version = "3.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -32,7 +33,11 @@ buildPythonPackage rec {
     hash = "sha256-wJDO666HC3EohfR+LbG5F0Cp/eL7q4kXniWhJfc7C3s=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
     click
     ansimarkup
     cachetools
