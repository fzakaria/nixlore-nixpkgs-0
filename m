From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.winsspi: migrate to pyproject
Date: Tue, 23 Jun 2026 07:06:41 +0000
Message-ID: <534501.patch.4b1e59dc2132@nixpkgs.nixlore.dev>
In-Reply-To: <534501@nixpkgs.nixlore.dev>
References: <534501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534501/commits/4b1e59dc21324b3b1629c6b9a2a2873671f3b2e2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/winsspi/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/winsspi/default.nix b/pkgs/development/python-modules/winsspi/default.nix
index f9e12c9c973a..dd0552f1bc26 100644
--- a/pkgs/development/python-modules/winsspi/default.nix
+++ b/pkgs/development/python-modules/winsspi/default.nix
@@ -2,20 +2,23 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   minikerberos,
 }:
 
 buildPythonPackage rec {
   pname = "winsspi";
   version = "0.0.11";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-AXC6SJ+iWPGqTmdgoWKEbD8tDUUcg2aD609hO2bdQfM=";
   };
 
-  propagatedBuildInputs = [ minikerberos ];
+  build-system = [ setuptools ];
+
+  dependencies = [ minikerberos ];
 
   # Module doesn't have tests
   doCheck = false;
