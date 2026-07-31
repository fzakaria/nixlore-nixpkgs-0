From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ttach: migrate to pyproject
Date: Fri, 31 Jul 2026 15:41:07 +0000
Message-ID: <547809.patch.24a5f9fcf020@nixpkgs.nixlore.dev>
In-Reply-To: <547809@nixpkgs.nixlore.dev>
References: <547809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547809/commits/24a5f9fcf0200d91bf590d118b968fd081d12179
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttach/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttach/default.nix b/pkgs/development/python-modules/ttach/default.nix
index 5984183b2dd4..d0741ca744d4 100644
--- a/pkgs/development/python-modules/ttach/default.nix
+++ b/pkgs/development/python-modules/ttach/default.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
   torch,
   buildPythonPackage,
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "ttach";
   version = "0.0.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qubvel";
@@ -18,7 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-R6QO+9hv0eI7dZW5iJf096+LU1q+vnmOpveurgZemPc=";
   };
 
-  propagatedBuildInputs = [ torch ];
+  build-system = [ setuptools ];
+
+  dependencies = [ torch ];
 
   nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "ttach" ];
