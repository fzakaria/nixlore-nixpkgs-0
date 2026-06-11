From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.lime: migrate to pyproject
Date: Thu, 11 Jun 2026 13:40:19 +0000
Message-ID: <530733.patch.66afda3cdafd@nixpkgs.nixlore.dev>
In-Reply-To: <530733@nixpkgs.nixlore.dev>
References: <530733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530733/commits/66afda3cdafd82f35ecd504a82f7b31cfc24d680
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lime/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
index ebbed5c79a01..407e362b121d 100644
--- a/pkgs/development/python-modules/lime/default.nix
+++ b/pkgs/development/python-modules/lime/default.nix
@@ -3,6 +3,8 @@
   fetchPypi,
   buildPythonPackage,
 
+  setuptools,
+
   matplotlib,
   numpy,
   scipy,
@@ -16,7 +18,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "lime";
   version = "0.2.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -30,7 +32,9 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "random_seed" "rng"
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     matplotlib
     numpy
     scipy
