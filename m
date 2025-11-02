From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.kerbad: cleanup
Date: Sun, 02 Nov 2025 20:56:49 +0000
Message-ID: <457902.patch.1dbbd6d5d149@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/1dbbd6d5d149712459a0aff47b5ea18b7cd11ebd
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kerbad/default.nix          | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/kerbad/default.nix b/pkgs/development/python-modules/kerbad/default.nix
index 34e238f4d97e..9d2f58b55d84 100644
--- a/pkgs/development/python-modules/kerbad/default.nix
+++ b/pkgs/development/python-modules/kerbad/default.nix
@@ -1,14 +1,18 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   asn1crypto,
   asysocks,
-  buildPythonPackage,
   cryptography,
-  fetchFromGitHub,
-  fetchPypi,
+  dnspython,
+  minikerberos,
   oscrypto,
-  pythonOlder,
-  setuptools,
   six,
   tqdm,
   unicrypto,
@@ -30,8 +34,10 @@ buildPythonPackage rec {
 
   dependencies = [
     asn1crypto
-    cryptography
     asysocks
+    cryptography
+    dnspython
+    minikerberos
     oscrypto
     six
     tqdm
