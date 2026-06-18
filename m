From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wurlitzer: migrate to pyproject
Date: Thu, 18 Jun 2026 14:36:38 +0000
Message-ID: <532998.patch.6bba0907bbf9@nixpkgs.nixlore.dev>
In-Reply-To: <532998@nixpkgs.nixlore.dev>
References: <532998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532998/commits/6bba0907bbf92f37beb247f08ca2a89e9acd2bde
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wurlitzer/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wurlitzer/default.nix b/pkgs/development/python-modules/wurlitzer/default.nix
index e91c8a2aeaa8..79a7ef8ff029 100644
--- a/pkgs/development/python-modules/wurlitzer/default.nix
+++ b/pkgs/development/python-modules/wurlitzer/default.nix
@@ -2,19 +2,22 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "wurlitzer";
   version = "3.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-v7kUSrnwJIfYArn/idvT+jgtCPc+EtuK3EwvsAzTm9k=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "wurlitzer" ];
