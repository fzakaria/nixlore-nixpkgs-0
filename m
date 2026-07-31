From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.grpcio-status: migrate to pyproject
Date: Fri, 31 Jul 2026 14:15:52 +0000
Message-ID: <547769.patch.4df8060c2ab8@nixpkgs.nixlore.dev>
In-Reply-To: <547769@nixpkgs.nixlore.dev>
References: <547769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547769/commits/4df8060c2ab86c014181f63b2024e6d8729a0942
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-status/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-status/default.nix b/pkgs/development/python-modules/grpcio-status/default.nix
index c84e1a0007ef..4c3ea6da80c1 100644
--- a/pkgs/development/python-modules/grpcio-status/default.nix
+++ b/pkgs/development/python-modules/grpcio-status/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   googleapis-common-protos,
   grpcio,
   protobuf,
@@ -13,7 +14,7 @@
 buildPythonPackage rec {
   pname = "grpcio-status";
   version = "1.84.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_status";
@@ -26,7 +27,9 @@ buildPythonPackage rec {
       --replace 'protobuf>=4.21.6' 'protobuf'
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     googleapis-common-protos
     grpcio
     protobuf
