From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.kerbad: 0.5.6-unstable-2025-10-07 -> 0.5.12
Date: Tue, 17 Nov 2026 12:32:24 +0000
Message-ID: <589497.patch.58cea60cdf09@nixpkgs.nixlore.dev>
In-Reply-To: <589497@nixpkgs.nixlore.dev>
References: <589497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589497/commits/58cea60cdf09fb5cbb11324fa37942e69b9d67cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kerbad/default.nix         | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/kerbad/default.nix b/pkgs/development/python-modules/kerbad/default.nix
index 68e87dcd6dff..54822bf73afa 100644
--- a/pkgs/development/python-modules/kerbad/default.nix
+++ b/pkgs/development/python-modules/kerbad/default.nix
@@ -1,33 +1,27 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
   asn1crypto,
   asysocks,
+  buildPythonPackage,
   cryptography,
   dnspython,
+  fetchPypi,
   minikerberos,
   oscrypto,
+  setuptools,
   six,
   tqdm,
   unicrypto,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "kerbad";
-  version = "0.5.6-unstable-2025-10-07";
+  version = "0.5.12";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "CravateRouge";
-    repo = "kerbad";
-    rev = "3c2284de4d2390e22026b550705622ed39e5c05a"; # no tag available
-    hash = "sha256-V4KaF6lsECoLVpGZTZ4p7q9drHSsrsLPI/9zEQpqm3I=";
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-mD35zFBCpdZg9DENnhVc7SWvu6GjZf/NCQP8UMRwhQI=";
   };
 
   build-system = [ setuptools ];
@@ -44,10 +38,10 @@ buildPythonPackage {
     unicrypto
   ];
 
-  # Module has no tests
+  # Tests require a live Kerberos server
   doCheck = false;
 
-  pythonImportsCheck = [ "minikerberos" ];
+  pythonImportsCheck = [ "kerbad" ];
 
   meta = {
     description = "Kerberos manipulation library in pure Python";
@@ -55,4 +49,4 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
