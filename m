From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.oci: 2.165.1 -> 2.190.0
Date: Thu, 05 Nov 2026 17:59:57 +0000
Message-ID: <583705.patch.44f9c71436e5@nixpkgs.nixlore.dev>
In-Reply-To: <583705@nixpkgs.nixlore.dev>
References: <583705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583705/commits/44f9c71436e516c4eef7bbdd8da6cbac62fd4450
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add missing dependencies for the newer sdk version
* this update should fix an issue when trying to use `oci fn` where the
oci-cli throws an error
---
 pkgs/development/python-modules/oci/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 66833243bfe9..4df5ccc28cdf 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -1,42 +1,53 @@
 {
   lib,
   buildPythonPackage,
+  aiohttp,
   certifi,
   circuitbreaker,
+  crc32c,
   cryptography,
   fetchFromGitHub,
+  pyjwt,
+  python-pkcs11,
   pyopenssl,
   python-dateutil,
   pytz,
+  urllib3,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "oci";
-  version = "2.165.1";
+  version = "2.190.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-python-sdk";
     tag = "v${version}";
-    hash = "sha256-pF3+0Hogk4FmPOp20ROVb3304+mGs0iUYeiNkszCGPY=";
+    hash = "sha256-FaKjwSV+d1+Syv8OwbDTRUJK8JYf7MJZGcZVv5STtvE=";
   };
 
   pythonRelaxDeps = [
     "cryptography"
     "pyOpenSSL"
+    "urllib3"
   ];
 
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     certifi
     circuitbreaker
+    crc32c
     cryptography
+    pyjwt
+    python-pkcs11
     pyopenssl
     python-dateutil
     pytz
+    urllib3
   ];
 
   # Tests fail: https://github.com/oracle/oci-python-sdk/issues/164
