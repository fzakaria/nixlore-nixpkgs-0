From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.btest: modernize
Date: Sun, 24 Aug 2025 02:15:01 +0000
Message-ID: <436337.patch.a397c9bbf2eb@nixpkgs.nixlore.dev>
In-Reply-To: <436337@nixpkgs.nixlore.dev>
References: <436337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436337/commits/a397c9bbf2eb21d2dc71f4ed38a253c54a5add3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btest/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/btest/default.nix b/pkgs/development/python-modules/btest/default.nix
index 2fcdc6ff4549..44a510dc8895 100644
--- a/pkgs/development/python-modules/btest/default.nix
+++ b/pkgs/development/python-modules/btest/default.nix
@@ -3,14 +3,15 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "btest";
   version = "1.2";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "zeek";
@@ -19,13 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-c+iWzqq0RiRkZlRYjUCXIaFqgnyFdbMAWDNrVYZUvgw=";
   };
 
+  build-system = [ setuptools ];
+
   # No tests available and no module to import
   doCheck = false;
 
   meta = with lib; {
     description = "Generic Driver for Powerful System Tests";
     homepage = "https://github.com/zeek/btest";
-    changelog = "https://github.com/zeek/btest/blob/${version}/CHANGES";
+    changelog = "https://github.com/zeek/btest/blob/${src.tag}/CHANGES";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
   };
