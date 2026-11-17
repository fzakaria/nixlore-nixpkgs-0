From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.badldap: 0.7.1-unstable-2025-10-28 -> 0.7.7
Date: Tue, 17 Nov 2026 12:32:25 +0000
Message-ID: <589497.patch.dee6e90af905@nixpkgs.nixlore.dev>
In-Reply-To: <589497@nixpkgs.nixlore.dev>
References: <589497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589497/commits/dee6e90af9053a514e4a2ae09f2a5c2fafeb7b25
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/badldap/default.nix        | 26 +++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/badldap/default.nix b/pkgs/development/python-modules/badldap/default.nix
index 290c57b6e9e1..b324803d51d3 100644
--- a/pkgs/development/python-modules/badldap/default.nix
+++ b/pkgs/development/python-modules/badldap/default.nix
@@ -1,17 +1,13 @@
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
   badauth,
+  buildPythonPackage,
+  fetchPypi,
   kerbad,
   prompt-toolkit,
+  setuptools,
   tabulate,
   tqdm,
   unicrypto,
@@ -20,16 +16,14 @@
   winacl,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "badldap";
-  version = "0.7.1-unstable-2025-10-28";
+  version = "0.7.7";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "CravateRouge";
-    repo = "badldap";
-    rev = "65af61fd7daf7dc7bef9c6248553398e6f604d43"; # no tag available
-    hash = "sha256-14mV+EBrpoR9suPmOYdt2ro1Gcrpj3tuVx/meaVKC2c=";
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-goDMe+P72KvUjTRGnb2BWN6ECfrfFy48MTjU4zdwa40=";
   };
 
   build-system = [ setuptools ];
@@ -57,6 +51,6 @@ buildPythonPackage {
     description = "LDAP library for auditing MS AD";
     homepage = "https://github.com/CravateRouge/badldap";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
