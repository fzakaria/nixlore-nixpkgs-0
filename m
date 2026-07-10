From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-psutil: migrate to pyproject
Date: Fri, 10 Jul 2026 14:14:41 +0000
Message-ID: <540365.patch.c8d9369eb749@nixpkgs.nixlore.dev>
In-Reply-To: <540365@nixpkgs.nixlore.dev>
References: <540365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540365/commits/c8d9369eb749f72fddb37dd69a9b6b54a8c47350
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-psutil/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-psutil/default.nix b/pkgs/development/python-modules/types-psutil/default.nix
index d740c0e012f2..89aec94b7847 100644
--- a/pkgs/development/python-modules/types-psutil/default.nix
+++ b/pkgs/development/python-modules/types-psutil/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "types-psutil";
   version = "7.2.1.20260116";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "types_psutil";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     hash = "sha256-RmG+XV16zV2K+wKpLQUWCmy7LOdHIyRbUfe6ff25+YE=";
   };
 
+  build-system = [ setuptools ];
+
   # Module doesn't have tests
   doCheck = false;
 
