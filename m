From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.oslo-concurrency: fetch from GitHub
Date: Sun, 31 Aug 2025 01:31:58 +0000
Message-ID: <438776.patch.a2c6c6a02761@nixpkgs.nixlore.dev>
In-Reply-To: <438776@nixpkgs.nixlore.dev>
References: <438776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438776/commits/a2c6c6a027610f682e21b0744608c4db93b455f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-concurrency/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-concurrency/default.nix b/pkgs/development/python-modules/oslo-concurrency/default.nix
index f64d6e7cdddf..80cb37c8c2d4 100644
--- a/pkgs/development/python-modules/oslo-concurrency/default.nix
+++ b/pkgs/development/python-modules/oslo-concurrency/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   bash,
   coreutils,
   debtcollector,
@@ -24,17 +24,14 @@ buildPythonPackage rec {
   version = "7.2.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "oslo_concurrency";
-    inherit version;
-    hash = "sha256-Fg6BTIVJ9qRk53oEJl7ZltWBvdP9O9Tr8xHTRGu34ao=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "oslo.concurrency";
+    tag = version;
+    hash = "sha256-72KatSWTCx4hyUel2Fu5yiqrdYveRGruvJDWWo1hkIk=";
   };
 
   postPatch = ''
-    # only a small portion of the listed packages are actually needed for running the tests
-    # so instead of removing them one by one remove everything
-    rm test-requirements.txt
-
     substituteInPlace oslo_concurrency/tests/unit/test_processutils.py \
       --replace-fail "/bin/bash" "${bash}/bin/bash" \
       --replace-fail "/usr/bin/true" "${coreutils}/bin/true" \
@@ -42,6 +39,8 @@ buildPythonPackage rec {
       --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
   '';
 
+  env.PBR_VERSION = version;
+
   build-system = [ setuptools ];
 
   dependencies = [
