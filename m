From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.apcaccess: migrate to pyproject
Date: Thu, 04 Jun 2026 12:32:04 +0000
Message-ID: <527957.patch.5148bf43fd82@nixpkgs.nixlore.dev>
In-Reply-To: <527957@nixpkgs.nixlore.dev>
References: <527957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527957/commits/5148bf43fd827ed56e3c7d1a104409ec72bb0089
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apcaccess/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/apcaccess/default.nix b/pkgs/development/python-modules/apcaccess/default.nix
index f3ada5f2a5ad..1fc9b155d61f 100644
--- a/pkgs/development/python-modules/apcaccess/default.nix
+++ b/pkgs/development/python-modules/apcaccess/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "apcaccess";
   version = "0.0.13";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flyte";
@@ -22,6 +23,8 @@ buildPythonPackage rec {
       --replace "setup_requires='pytest-runner'," ""
   '';
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "apcaccess" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
