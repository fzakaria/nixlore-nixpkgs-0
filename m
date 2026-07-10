From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.signedjson: migrate to pyproject
Date: Fri, 10 Jul 2026 07:59:12 +0000
Message-ID: <540239.patch.4b9783f06470@nixpkgs.nixlore.dev>
In-Reply-To: <540239@nixpkgs.nixlore.dev>
References: <540239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540239/commits/4b9783f064704b77c46901f6284b0cedf1a5b6b8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signedjson/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/signedjson/default.nix b/pkgs/development/python-modules/signedjson/default.nix
index a7f31be0f5f3..f7f05fd75d25 100644
--- a/pkgs/development/python-modules/signedjson/default.nix
+++ b/pkgs/development/python-modules/signedjson/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   canonicaljson,
   fetchPypi,
+  setuptools,
   pynacl,
   pytestCheckHook,
   setuptools-scm,
@@ -12,16 +13,19 @@
 buildPythonPackage rec {
   pname = "signedjson";
   version = "1.1.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-zZHFavU/Fp7wMsYunEoyktwViGaTMxjQWS40Yts9ZJI=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     canonicaljson
     unpaddedbase64
     pynacl
