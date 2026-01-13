From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pywbem: 1.7.3 -> 1.8.1
Date: Tue, 13 Jan 2026 01:56:33 +0000
Message-ID: <479546.patch.54be93a60282@nixpkgs.nixlore.dev>
In-Reply-To: <479546@nixpkgs.nixlore.dev>
References: <479546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479546/commits/54be93a60282e582e10d68919f740d2f722ec850
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywbem/default.nix            | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywbem/default.nix b/pkgs/development/python-modules/pywbem/default.nix
index 02e263e17e97..c160eeaf983e 100644
--- a/pkgs/development/python-modules/pywbem/default.nix
+++ b/pkgs/development/python-modules/pywbem/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   decorator,
   fetchPypi,
+  setuptools,
+  setuptools-scm,
   formencode,
   httpretty,
   libxml2,
@@ -24,14 +26,24 @@
 
 buildPythonPackage rec {
   pname = "pywbem";
-  version = "1.7.3";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0fCi69T/7e+NBnrzhVIW21GQx/byfI0tzUZ+CXAckLA=";
+    hash = "sha256-P+/sNPckpVHkLKOJ0ILQKf7QO0/xSsyO9cfLkv3aE1s=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools-scm>=9.2.0" "setuptools-scm"
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     mock
     nocasedict
