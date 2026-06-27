From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xstatic-jquery: modernize
Date: Sat, 27 Jun 2026 06:19:56 +0000
Message-ID: <535922.patch.0b54644fec11@nixpkgs.nixlore.dev>
In-Reply-To: <535922@nixpkgs.nixlore.dev>
References: <535922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535922/commits/0b54644fec117d1fcf27f91b5356752e6187b48f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xstatic-jquery/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-jquery/default.nix b/pkgs/development/python-modules/xstatic-jquery/default.nix
index 68ba4b118430..8cfdffcf72c5 100644
--- a/pkgs/development/python-modules/xstatic-jquery/default.nix
+++ b/pkgs/development/python-modules/xstatic-jquery/default.nix
@@ -10,10 +10,12 @@ buildPythonPackage (finalAttrs: {
   version = "3.5.1.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "XStatic-jQuery";
     inherit (finalAttrs) version;
-    sha256 = "e0ae8f8ec5bbd28045ba4bca06767a38bd5fc27cf9b71f434589f59370dcd323";
+    hash = "sha256-4K6PjsW70oBFukvKBnZ6OL1fwnz5tx9DRYn1k3Dc0yM=";
   };
 
   build-system = [ setuptools ];
@@ -21,6 +23,8 @@ buildPythonPackage (finalAttrs: {
   # no tests implemented
   doCheck = false;
 
+  pythonImportsCheck = [ "xstatic.pkg.jquery" ];
+
   meta = {
     homepage = "https://jquery.org";
     description = "jquery packaged static files for python";
