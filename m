From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xstatic-bootbox: migrate to pyproject
Date: Sat, 27 Jun 2026 12:23:49 +0000
Message-ID: <536018.patch.306f15149a68@nixpkgs.nixlore.dev>
In-Reply-To: <536018@nixpkgs.nixlore.dev>
References: <536018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536018/commits/306f15149a68c96d28b4faaf13e6bc5d86f528ce
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xstatic-bootbox/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-bootbox/default.nix b/pkgs/development/python-modules/xstatic-bootbox/default.nix
index 6f37fd300306..823cc84e3df4 100644
--- a/pkgs/development/python-modules/xstatic-bootbox/default.nix
+++ b/pkgs/development/python-modules/xstatic-bootbox/default.nix
@@ -2,12 +2,13 @@
   buildPythonPackage,
   lib,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "xstatic-bootbox";
   version = "5.5.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "XStatic-Bootbox";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     sha256 = "4b2120bb33a1d8ada8f9e0532ad99987aa03879b17b08bfdc6b8326d6eb7c205";
   };
 
+  build-system = [ setuptools ];
+
   # no tests implemented
   doCheck = false;
 
