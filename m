From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-kafka: depend on kafka-python
Date: Wed, 10 Sep 2025 06:41:03 +0000
Message-ID: <441688.patch.156b8dbaac8c@nixpkgs.nixlore.dev>
In-Reply-To: <441688@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688/commits/156b8dbaac8ca57b5d42d435993407fbc260441f
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-kafka/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-kafka/default.nix b/pkgs/development/python-modules/pytest-kafka/default.nix
index 1da9b7d6b6dd..af77b53c8186 100644
--- a/pkgs/development/python-modules/pytest-kafka/default.nix
+++ b/pkgs/development/python-modules/pytest-kafka/default.nix
@@ -1,9 +1,13 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitLab,
+  lib,
+
+  # build system
   setuptools,
-  kafka-python-ng,
+
+  # dependencies
+  kafka-python,
   port-for,
   pytest,
 }:
@@ -23,7 +27,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    kafka-python-ng
+    kafka-python
     port-for
     pytest
   ];
