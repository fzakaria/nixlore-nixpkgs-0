From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] corsair: migrate to pyproject
Date: Sat, 16 May 2026 02:00:49 +0000
Message-ID: <520690.patch.83287ca6cb3c@nixpkgs.nixlore.dev>
In-Reply-To: <520690@nixpkgs.nixlore.dev>
References: <520690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520690/commits/83287ca6cb3cc764ce69d5ea80b8768012f090a3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/corsair-scan/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/corsair-scan/default.nix b/pkgs/development/python-modules/corsair-scan/default.nix
index 364ce1081940..a3b9c9676e18 100644
--- a/pkgs/development/python-modules/corsair-scan/default.nix
+++ b/pkgs/development/python-modules/corsair-scan/default.nix
@@ -6,6 +6,7 @@
   mock,
   pytestCheckHook,
   requests,
+  setuptools,
   tldextract,
   urllib3,
   validators,
@@ -14,7 +15,7 @@
 buildPythonPackage rec {
   pname = "corsair-scan";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Santandersecurityresearch";
@@ -28,7 +29,9 @@ buildPythonPackage rec {
       --replace "'pytest-runner'," ""
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     validators
     requests
     urllib3
