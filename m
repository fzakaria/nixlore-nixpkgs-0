From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xstatic-jquery: migrate to pyproject
Date: Sat, 27 Jun 2026 06:19:55 +0000
Message-ID: <535922.patch.a244d9ae7f72@nixpkgs.nixlore.dev>
In-Reply-To: <535922@nixpkgs.nixlore.dev>
References: <535922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535922/commits/a244d9ae7f72f2a0ca5a49417102d8a702b59db0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xstatic-jquery/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-jquery/default.nix b/pkgs/development/python-modules/xstatic-jquery/default.nix
index d503a4b38e3a..68ba4b118430 100644
--- a/pkgs/development/python-modules/xstatic-jquery/default.nix
+++ b/pkgs/development/python-modules/xstatic-jquery/default.nix
@@ -2,12 +2,13 @@
   buildPythonPackage,
   lib,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "xstatic-jquery";
   version = "3.5.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "XStatic-jQuery";
@@ -15,6 +16,8 @@ buildPythonPackage (finalAttrs: {
     sha256 = "e0ae8f8ec5bbd28045ba4bca06767a38bd5fc27cf9b71f434589f59370dcd323";
   };
 
+  build-system = [ setuptools ];
+
   # no tests implemented
   doCheck = false;
 
