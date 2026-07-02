From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wsdiscovery: fix hash
Date: Thu, 02 Jul 2026 16:42:15 +0000
Message-ID: <537872.patch.e69584ac86fd@nixpkgs.nixlore.dev>
In-Reply-To: <537872@nixpkgs.nixlore.dev>
References: <537872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537872/commits/e69584ac86fda14a95426c1ea0c272edfe204bab
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wsdiscovery/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wsdiscovery/default.nix b/pkgs/development/python-modules/wsdiscovery/default.nix
index 86cc45eecc72..c58dc6d4a692 100644
--- a/pkgs/development/python-modules/wsdiscovery/default.nix
+++ b/pkgs/development/python-modules/wsdiscovery/default.nix
@@ -3,8 +3,8 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
+  ifaddr,
   mock,
-  netifaces,
   pytestCheckHook,
   setuptools,
 }:
@@ -17,15 +17,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "andreikop";
     repo = "python-ws-discovery";
-    rev = "v${version}";
-    hash = "sha256-6LGZogNRCnmCrRXvHq9jmHwqW13KQPpaGaao/52JPtk=";
+    tag = "v${version}";
+    hash = "sha256-c9ExGiNo0j+h1U9yKU3OtInawJXivBxdzAGvrSfi7VE=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     click
-    netifaces
+    ifaddr
   ];
 
   nativeCheckInputs = [
